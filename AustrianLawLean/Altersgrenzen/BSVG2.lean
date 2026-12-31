import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BSVG.Beitrag

/-!
# Übersicht „Altersgrenzen“: BSVG, Paket 2

Zeile der Seite `site/beitraege/altersgrenzen/BSVG-2.md`: halbe Beiträge für mitarbeitende Kinder unter 18 (§ 24 Abs 3
BSVG), gebunden an `BSVG.Beitrag.selbstKind`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: halbe Beiträge für mitarbeitende Kinder unter 18 (§ 24 Abs 3 BSVG) | `bsvg2_kinder_halbe_beitraege`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BSVG2

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | bsvgKinderHalberBeitrag
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bsvgKinderHalberBeitrag => 18

def beginn : Zeile → Beginn
  | .bsvgKinderHalberBeitrag => .geburtstag

def thema : Zeile → Thema
  | .bsvgKinderHalberBeitrag => .geldPension

/-- § 24 Abs 3: Bei 1 000 Euro Grundlage 2026 zahlt ein mitarbeitendes Kind die Hälfte: 34 und 85 Euro statt 68 und
    170 Euro. -/
theorem bsvg2_kinder_halbe_beitraege :
    alter .bsvgKinderHalberBeitrag = 18 ∧ BSVG.Beitrag.selbstKind BSVG.Beitrag.pvSelbst2026 100000 = 11900 ∧
    BSVG.Beitrag.selbst BSVG.Beitrag.pvSelbst2026 100000 = 23800 := by decide

end AustrianLawLean.Altersgrenzen.BSVG2
