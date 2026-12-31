import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.VbgVolksabstG.Stimmrecht

/-!
# Übersicht ‚Altersgrenzen‘: Mitstimmen bei Volksabstimmungen in Vorarlberg

Zeile der Seite `site/beitraege/altersgrenzen/VbgVolksabstG.md`, gebunden an `VbgVolksabstG.Stimmrecht`.

## Geltungsbeginn

§ 2 gilt in der modellierten Fassung seit 1. Jänner 2019 (§ 96 Abs 2). Die gebundenen Funktionen nehmen den Stichtag und geben davor
`none`; die Zeile der Übersicht gilt für heutige Abstimmungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Stimmrecht bei Volksabstimmungen in Vorarlberg ab 16 (§ 2 LVolksabstG) | `vbgvolksabstg_stimmalter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.VbgVolksabstG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.VbgVolksabstG

inductive Zeile where
  | stimmalter
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .stimmalter => 16

def beginn : Zeile → Beginn
  | .stimmalter => .geburtstag

def thema : Zeile → Thema
  | .stimmalter => .waehlenStaat

/-- § 2 Abs 1 und 3: Am 16. Geburtstag alt genug, zwei Tage davor nicht (Vortag offen); bei Abstimmungen der Gemeinde stimmen auch
ausländische Unionsbürger mit. -/
theorem vbgvolksabstg_stimmalter_zeile :
    alter .stimmalter = 16 ∧
    stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 7⟩ = some .ja ∧
    stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 5⟩ = some .nein ∧
    stimmrechtGemeinde musterUnionsbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 7⟩ = some .ja := by decide +kernel

end AustrianLawLean.Altersgrenzen.VbgVolksabstG
