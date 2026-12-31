import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.OoeLVBG.Teilzeit

/-!
# Altersgrenze für die Übersicht: Teilzeit fürs Kind bis zum 8. Geburtstag (§ 25a Abs 3 Oö. LVBG)

## Geltungsbeginn

Die Zeile beschreibt die Fassung ab 1. August 2022; siehe `AustrianLawLean.OoeLVBG.Teilzeit`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Teilzeit fürs Kind bis zum 8. Geburtstag (§ 25a Abs 3 Oö. LVBG) | `oolvbg_teilzeit_bis_8`

namespace AustrianLawLean.Altersgrenzen.OoeLVBG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.OoeLVBG.Teilzeit (teilzeit musterLage)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | teilzeitKind
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .teilzeitKind => 8

def beginn : Zeile → Beginn
  | .teilzeitKind => .umGeburtstag

def thema : Zeile → Thema
  | .teilzeitKind => .arbeit

/-- § 25a Abs 3: Kind geboren am 10. März 2020: am Tag vor dem 8. Geburtstag zu gewähren, am Geburtstag offen. -/
theorem oolvbg_teilzeit_bis_8 :
    alter .teilzeitKind = 8 ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 9⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 10⟩ } = some .offen := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.OoeLVBG
