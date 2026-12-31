import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MusThG.Anerkennung

/-!
# Ausgesetztes Anerkennungsverfahren fortsetzen (§ 14a Abs 5 MusThG)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ausgesetztes Anerkennungsverfahren fortsetzen (§ 14a Abs 5 MusThG) | `musth_fortsetzung_zwei_jahre`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.MusThG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Fortsetzung des ausgesetzten Anerkennungsverfahrens. -/
  | fortsetzung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fortsetzung => .jahre 2

def beginn : Zeile → Beginn
  | .fortsetzung => .eintrittEreignis

def frei : Zeile → Frei
  | .fortsetzung => .offen

/-- Aussetzungsantrag am 15. Jänner 2027: Am 15. Jänner 2029 ist noch nichts einzustellen, am 16. Jänner 2029 schon. -/
theorem musth_fortsetzung_zwei_jahre :
    dauer .fortsetzung = .jahre 2 ∧
    AustrianLawLean.MusThG.Anerkennung.verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = some nein ∧
    AustrianLawLean.MusThG.Anerkennung.verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = some ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.MusThG
