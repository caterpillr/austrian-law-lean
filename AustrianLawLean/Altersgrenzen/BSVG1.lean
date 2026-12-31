import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BSVG.Pflicht

/-!
# Übersicht „Altersgrenzen“: BSVG, Paket 1

Zeile der Seite `site/beitraege/altersgrenzen/BSVG-1.md`, gebunden an `BSVG.Pflicht.alterErfuellt`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Kinder am Hof ab 15 pflichtversichert (§ 2 Abs 4 BSVG) | `bsvg_kinder_ab_15`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BSVG1

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | bsvgKinderPflicht15
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bsvgKinderPflicht15 => 15

def beginn : Zeile → Beginn
  | .bsvgKinderPflicht15 => .geburtstag

def thema : Zeile → Thema
  | .bsvgKinderPflicht15 => .geldPension

/-- § 2 Abs 4: Mitarbeitende Kinder sind erst ab 15 nach § 2 Abs 1 Z 2 versichert. -/
theorem bsvg_kinder_ab_15 :
    BSVG.Pflicht.alterErfuellt .kranken .z2 (alter .bsvgKinderPflicht15 - 1) = false ∧
    BSVG.Pflicht.alterErfuellt .kranken .z2 (alter .bsvgKinderPflicht15) = true ∧
    BSVG.Pflicht.alterErfuellt .pension .z2 (alter .bsvgKinderPflicht15 - 1) = false ∧
    BSVG.Pflicht.alterErfuellt .pension .z2 (alter .bsvgKinderPflicht15) = true := by decide

end AustrianLawLean.Altersgrenzen.BSVG1
