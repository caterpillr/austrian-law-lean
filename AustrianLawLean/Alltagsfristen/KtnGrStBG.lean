import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnGrStBG.Befreiung

/-!
# Frist aus dem Kärntner Grundsteuerbefreiungsgesetz für die Übersicht (§ 5 Abs 1)

Zeile der Fristen-Seite zum Antrag auf Grundsteuerbefreiung. Die Grenze stammt aus `KtnGrStBG.antragRechtzeitig`.

## Geltungsbeginn

Die gebundene Funktion hat keine eigene Zeitgrenze; abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Grundsteuerbefreiung in Kärnten | `ktngrstbg_antrag_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KtnGrStBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Grundsteuerbefreiung (§ 5 Abs 1). -/
  | grundsteuerAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .grundsteuerAntrag => .monate 6

def beginn : Zeile → Beginn
  | .grundsteuerAntrag => .eintrittEreignis

def frei : Zeile → Frei
  | .grundsteuerAntrag => .offen

/-- Vollendungsmeldung am 1. März 2027: Antrag am 1. September rechtzeitig, am 2. September nicht. -/
theorem ktngrstbg_antrag_uebersicht :
    dauer .grundsteuerAntrag = .monate 6 ∧
    AustrianLawLean.KtnGrStBG.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    AustrianLawLean.KtnGrStBG.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnGrStBG
