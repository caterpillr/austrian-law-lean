import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirGrStBG.Befreiung

/-!
# Frist aus dem Tiroler Grundsteuerbefreiungsgesetz 1987 für die Übersicht (§ 4)

Zeile der Fristen-Seite zum Antrag auf Grundsteuerbefreiung. Die Grenze stammt aus `TirGrStBG.antragRechtzeitig`.

## Geltungsbeginn

Die gebundene Funktion hat keine eigene Zeitgrenze; abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Grundsteuerbefreiung in Tirol | `tirgrstbg_antrag_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.TirGrStBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Grundsteuerbefreiung (§ 4). -/
  | grundsteuerAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .grundsteuerAntrag => .monate 3

def beginn : Zeile → Beginn
  | .grundsteuerAntrag => .zustellung

def frei : Zeile → Frei
  | .grundsteuerAntrag => .offen

/-- Zustellung am 1. März 2027: Antrag am 1. Juni rechtzeitig, am 2. Juni ist die Folge nicht geregelt. -/
theorem tirgrstbg_antrag_uebersicht :
    dauer .grundsteuerAntrag = .monate 3 ∧
    AustrianLawLean.TirGrStBG.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.TirGrStBG.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirGrStBG
