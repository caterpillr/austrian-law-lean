import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AerzteG.Verjaehrungshemmung

/-!
# Hemmung der Verjährung durch Vermittlung (§ 58a Ärztegesetz 1998) für die Übersicht

## Geltungsbeginn

Seit 1. Dezember 2016.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Höchstdauer der Verjährungshemmung durch Vermittlung (§ 58a Ärztegesetz 1998) | `aerzte_hemmung_dauer`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.AerzteG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Höchstdauer der Hemmung (§ 58a Abs 3). -/
  | hemmung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .hemmung => .monate 18

def beginn : Zeile → Beginn
  | .hemmung => .einlangenAnsuchen

def frei : Zeile → Frei
  | .hemmung => .offen

/-- Ein Ersuchen, das am 2. März 2027 einlangt, hemmt höchstens bis 2. September 2028. -/
theorem aerzte_hemmung_dauer :
    dauer .hemmung = .monate 18 ∧
    AustrianLawLean.AerzteG.Verjaehrungshemmung.hemmungEnde ⟨2027, 3, 2⟩ none = ⟨2028, 9, 2⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.AerzteG
