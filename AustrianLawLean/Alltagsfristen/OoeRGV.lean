import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeRGV.Reisegebuehr

/-!
# Frist aus der Oö. Landes-Reisegebührenvorschrift für die Übersicht (§ 37 Abs 1)

Die Zeile der Fristen-Seite zur Reiserechnung nach einer Dienstreise. Ob ein Ende an einem freien Tag rückt, ist offen
(siehe `OoeRGV.Reisegebuehr`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Reiserechnung bis zum Ende des sechsten Kalendermonats (§ 37 Abs 1 Oö. LRGV) | `oolrgv_reiserechnung_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.OoeRGV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.OoeRGV (fristergebnis)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Reiserechnung (§ 37 Abs 1). -/
  | reiserechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .reiserechnung => .monate 6

def beginn : Zeile → Beginn
  | .reiserechnung => .eintrittEreignis

def frei : Zeile → Frei
  | .reiserechnung => .offen

/-- Dienstreise bis 15. Juli 2027: bis 31. Jänner 2028 rechtzeitig, am 1. Februar verspätet (der 31. ist ein Montag). -/
theorem oolrgv_reiserechnung_sechs_monate :
    dauer .reiserechnung = .monate 6 ∧ fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 1, 31⟩ ⟨2028, 1, 31⟩ = .rechtzeitig ∧
    fristergebnis ⟨2027, 7, 15⟩ ⟨2028, 2, 1⟩ ⟨2028, 1, 31⟩ = .verspaetet := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.OoeRGV
