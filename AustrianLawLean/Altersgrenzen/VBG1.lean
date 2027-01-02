import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.VBG.Aufnahme

/-!
# Übersicht „Altersgrenzen“: VBG, Paket 1

Zeile der Seite `site/beitraege/altersgrenzen/VBG-1.md`. Sie ist an `VBG.Aufnahme.mindestalterErfuellt` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.VBG1

open AustrianLawLean.Grundlagen
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | aufnahmeAlsVertragsbedienstete
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .aufnahmeAlsVertragsbedienstete => 15

def beginn : Zeile → Beginn
  | .aufnahmeAlsVertragsbedienstete => .geburtstag

def thema : Zeile → Thema
  | .aufnahmeAlsVertragsbedienstete => .arbeit

/-- § 3 Abs 1 Z 4: Am Geburtstag erfüllt, am Tag davor nicht. -/
theorem vbg_mindestalter_wirkt_ab :
    VBG.Aufnahme.mindestalterErfuellt ⟨2012, 3, 10⟩ ⟨2012 + alter .aufnahmeAlsVertragsbedienstete, 3, 10⟩ = true ∧
    VBG.Aufnahme.mindestalterErfuellt ⟨2012, 3, 10⟩ ⟨2012 + alter .aufnahmeAlsVertragsbedienstete, 3, 9⟩ = false := by decide

end AustrianLawLean.Altersgrenzen.VBG1
