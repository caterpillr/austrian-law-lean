import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BKUVG.Hinterbliebenenrente

/-!
# Übersicht „Altersgrenzen“: B-KUVG, Paket 4

Zeilen der Seite `site/beitraege/altersgrenzen/BKUVG-4.md`, gebunden an `BKUVG.Versehrtenrente.kinderzuschussAlter`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Kinderzuschuss und Waisenrente der Beamten-Unfallversicherung mit 18 und 27 (§§ 105, 115 B-KUVG) | `bkuvg_uv_kinder_18_27`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BKUVG4

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.ASVG.Kindeseigenschaft (lernend)

inductive Zeile where
  | bkuvgKind18
  | bkuvgKind27
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bkuvgKind18 => 18
  | .bkuvgKind27 => 27

def beginn : Zeile → Beginn
  | .bkuvgKind18 | .bkuvgKind27 => .umGeburtstag

def thema : Zeile → Thema
  | .bkuvgKind18 | .bkuvgKind27 => .geldPension

/-- § 105 Abs 3: Ab 18 nur mit Antrag und Grund; mit 27 endet die Ausbildung als Grund. -/
theorem bkuvg_uv_kinder_18_27 :
    BKUVG.Versehrtenrente.kinderzuschussAlter (lernend (alter .bkuvgKind18)) false .nein = .nein ∧
    BKUVG.Versehrtenrente.kinderzuschussAlter (lernend (alter .bkuvgKind18)) true .nein = .ja ∧
    BKUVG.Versehrtenrente.kinderzuschussAlter (lernend (alter .bkuvgKind27 - 1)) true .nein = .ja ∧
    BKUVG.Versehrtenrente.kinderzuschussAlter (lernend (alter .bkuvgKind27)) true .nein = .nein := by decide

end AustrianLawLean.Altersgrenzen.BKUVG4
