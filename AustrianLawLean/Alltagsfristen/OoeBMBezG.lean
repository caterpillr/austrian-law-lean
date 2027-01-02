import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeBMBezG.Pension

/-!
# Laufende Entschädigung für Bürgermeister in Oberösterreich für die Übersicht (§ 15 Abs 2 Oö. BMBezG)

Die Zeile zum Antrag auf die laufende Entschädigung; die Rechnung kommt aus `OoeBMBezG.Pension`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Oberösterreich, laufende Entschädigung für Bürgermeister beantragen (§ 15 Abs 2 Oö. BMBezG) | `ooe_buergermeister_entschaedigung_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.OoeBMBezG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag binnen sechs Monaten nach dem Anfallstag (§ 15 Abs 2). -/
  | entschaedigungBeantragen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigungBeantragen => .monate 6

def beginn : Zeile → Beginn
  | .entschaedigungBeantragen => .voraussetzungErfuellt

def frei : Zeile → Frei
  | .entschaedigungBeantragen => .offen

open AustrianLawLean.OoeBMBezG.Pension in
/-- Anfallstag 1. Jänner 2027: Antrag am 1. Juli wahrt den Beginn, am 2. Juli beginnt die Leistung erst am 1. August. -/
theorem ooe_buergermeister_entschaedigung_sechs_monate :
    dauer .entschaedigungBeantragen = .monate 6 ∧
    ooeBmbezg_entschaedigungAb ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    ooeBmbezg_entschaedigungAb ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = some ⟨2027, 8, 1⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeBMBezG
