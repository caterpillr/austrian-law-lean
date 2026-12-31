import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Langzeitversicherte617

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 22

Zeile der Seite `site/beitraege/altersgrenzen/ASVG-22.md`. Sie ist an `ASVG.Langzeitversicherte617.alter13` und
`ASVG.Langzeitversicherte617.monate13` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG22

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.ASVG.Langzeitversicherte617

inductive Zeile where
  | langzeitpension
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .langzeitpension => 62

def beginn : Zeile → Beginn
  | .langzeitpension => .stichtag

def thema : Zeile → Thema
  | .langzeitpension => .geldPension

/-- § 617 Abs 13: Männer ab Jahrgang 1954 und Frauen ab Juli 1965 ab 62 mit 540 Beitragsmonaten. -/
theorem asvg_langzeit_ab_62 :
    alter13 .maennlich ⟨1965, 3⟩ = alter .langzeitpension * 12 ∧ alter13 .weiblich ⟨1965, 7⟩ = alter .langzeitpension * 12 ∧
    alter13 .weiblich ⟨1965, 6⟩ = 738 ∧ monate13 .maennlich ⟨1965, 3⟩ = 540 ∧ monate13 .weiblich ⟨1965, 7⟩ = 540 := by decide

end AustrianLawLean.Altersgrenzen.ASVG22
