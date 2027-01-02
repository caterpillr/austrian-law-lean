import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeFLG.Bewertung

/-!
# Frist für den Antrag auf Neubewertung (§ 12 Abs 2 NÖ FLG) für die Übersicht

## Geltungsbeginn

Seit 1. Jänner 2015.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Neubewertung nach Elementarereignis (§ 12 Abs 2 NÖ FLG) | `noeflg_fristen_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.NOeFLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Neubewertung (§ 12 Abs 2). -/
  | neubewertung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .neubewertung => .monate 2

def beginn : Zeile → Beginn
  | .neubewertung => .eintrittEreignis

def frei : Zeile → Frei
  | .neubewertung => .auchHeiligabend

/-- Die Frist am Modell: letzter Tag ja, Tag danach nein. -/
theorem noeflg_fristen_uebersicht :
    dauer .neubewertung = .monate 2 ∧
    AustrianLawLean.NOeFLG.Bewertung.neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
    AustrianLawLean.NOeFLG.Bewertung.neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOeFLG
