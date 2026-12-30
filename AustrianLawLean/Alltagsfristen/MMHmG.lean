import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MMHmG.Ergaenzung

/-!
# Alter der Nachweise bei der Meldung als freiberuflicher Heilmasseur (§ 46 Abs 1 Z 2 und 3 MMHmG)

Die Zeile der Fristen-Seite. Die Funktion kommt aus `MMHmG.Ergaenzung.nachweisAktuell`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Strafregisterbescheinigung und ärztliches Zeugnis höchstens drei Monate alt (§ 46 Abs 1 Z 2 und 3 MMHmG) | `mmhmg_nachweise_hoechstens_drei_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.MMHmG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Alter der Bescheinigungen bei der Meldung (§ 46 Abs 1 Z 2 und 3). -/
  | nachweiseHeilmasseur
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .nachweiseHeilmasseur => .monate 3

def beginn : Zeile → Beginn
  | .nachweiseHeilmasseur => .eintrittEreignis

def frei : Zeile → Frei
  | .nachweiseHeilmasseur => .keine

/-- Ausgestellt am 15. Jänner 2027: bei einer Meldung am 15. April noch gültig, am 16. April nicht. -/
theorem mmhmg_nachweise_hoechstens_drei_monate :
    dauer .nachweiseHeilmasseur = .monate 3 ∧
    AustrianLawLean.MMHmG.Ergaenzung.nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = ja ∧
    AustrianLawLean.MMHmG.Ergaenzung.nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.MMHmG
