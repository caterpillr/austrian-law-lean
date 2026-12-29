import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.ASVG.Einzelvertrag343

/-!
# Übersicht „Altersgrenzen“: ASVG, Paket 14

Zeile der Seite `site/beitraege/altersgrenzen/ASVG-14.md`. Sie ist an `ASVG.Gesamtvertrag341.altersgrenzeJahre` und
`ASVG.Einzelvertrag343.altersende` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.ASVG14

open AustrianLawLean.Altersgrenzen.Uebersicht (Thema)

inductive Zeile where
  | kassenvertragArzt
  deriving DecidableEq, Repr

/-- Der Zeitpunkt, zu dem die Grenze wirkt. -/
inductive Beginn where
  | quartalsende
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .kassenvertragArzt => 70

def beginn : Zeile → Beginn
  | .kassenvertragArzt => .quartalsende

def thema : Zeile → Thema
  | .kassenvertragArzt => .arbeit

/-- Ohne niedrigere Vereinbarung gilt 70; wer am 17. Mai 2028 so alt wird, verliert den Vertrag erst mit Ablauf des 30. Juni. -/
theorem asvg_kassenvertrag_altersgrenze_uebersicht :
    ASVG.Gesamtvertrag341.altersgrenzeJahre none true = some (alter .kassenvertragArzt) ∧
    ASVG.Einzelvertrag343.altersende ⟨1958, 5, 17⟩ (alter .kassenvertragArzt) = some ⟨2028, 6, 30⟩ := by decide +kernel

end AustrianLawLean.Altersgrenzen.ASVG14
