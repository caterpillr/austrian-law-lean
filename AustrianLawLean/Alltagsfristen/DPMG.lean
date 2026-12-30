import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.DPMG.Fristen

/-!
# Angaben für die Plattform-Meldung für die Übersicht (§ 20 Abs 3 DPMG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: fehlende Angaben nach der zweiten Mahnung nachreichen (§ 20 Abs 3 DPMG) | `dpmg_mahnung_frist`

namespace AustrianLawLean.Alltagsfristen.DPMG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nachreichen nach der zweiten Mahnung (§ 20 Abs 3). -/
  | nachreichen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .nachreichen => .tage 7

def beginn : Zeile → Beginn
  | .nachreichen => .eintrittEreignis

def frei : Zeile → Frei
  | .nachreichen => .offen

set_option maxRecDepth 100000 in
/-- Zweite Mahnung am 11. 1. 2027: am 18. 1. nachgereicht hat keine Folge. -/
theorem dpmg_mahnung_frist :
    dauer .nachreichen = .tage 7 ∧
    AustrianLawLean.DPMG.folgeNachZweiterMahnung ⟨2027, 1, 11⟩ (some ⟨2027, 1, 18⟩) ⟨2027, 4, 1⟩ = some .keine := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.DPMG
