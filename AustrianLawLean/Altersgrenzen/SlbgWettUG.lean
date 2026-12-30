import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SlbgWettUG.Wettkunden

/-!
# Übersicht „Altersgrenzen“: Wettkundenkarte in Salzburg (§ 20 Abs 4 S.WuG)

## Geltungsbeginn

§ 20 S.WuG in der gelesenen Fassung gilt seit 1. Mai 2023; die gebundene Funktion gibt davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wettkundenkarte in Salzburg ab 18 (§ 20 Abs 4 S.WuG) | `slbg_wettkundenkarte_ab`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | wettkundenkarte
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .wettkundenkarte => 18

def beginn : Zeile → Beginn
  | .wettkundenkarte => .geburtstag

def thema : Zeile → Thema
  | .wettkundenkarte => .freizeit

/-- Geboren am 15. September 2008: am 14. September 2026 keine Karte, am Geburtstag schon. -/
theorem slbg_wettkundenkarte_ab :
    alter .wettkundenkarte = 18 ∧
    AustrianLawLean.SlbgWettUG.karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 14⟩ .ja = nein ∧
    AustrianLawLean.SlbgWettUG.karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 15⟩ .ja = ja := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.SlbgWettUG
