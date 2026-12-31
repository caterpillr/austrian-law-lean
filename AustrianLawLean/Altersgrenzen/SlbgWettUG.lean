import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SlbgWettUG.Wettkunden

/-!
# Übersicht „Altersgrenzen“: Wetten und Wettkundenkarte in Salzburg (§§ 15 Z 12 und 20 Abs 4 S.WuG)

## Geltungsbeginn

§ 20 S.WuG in der gelesenen Fassung gilt seit 1. Mai 2023, § 15 seit 1. Juni 2017; die gebundenen Funktionen geben davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wettkundenkarte in Salzburg und Wetten ab 18 (§§ 15 Z 12, 20 Abs 4 S.WuG) | `slbg_wettkundenkarte_ab`, `slbg_wette_ab_18`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | wettkundenkarte
  | wette
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .wettkundenkarte => 18
  | .wette => 18

def beginn : Zeile → Beginn
  | .wettkundenkarte => .geburtstag
  | .wette => .geburtstag

def thema : Zeile → Thema
  | .wettkundenkarte => .freizeit
  | .wette => .freizeit

/-- Geboren am 15. September 2008: am 14. September 2026 keine Karte, am Geburtstag schon. -/
theorem slbg_wettkundenkarte_ab :
    alter .wettkundenkarte = 18 ∧
    AustrianLawLean.SlbgWettUG.karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 14⟩ .ja = nein ∧
    AustrianLawLean.SlbgWettUG.karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 15⟩ .ja = ja := by
  decide +kernel

/-- Mit einer minderjährigen Person ist jede Wette verboten, auch eine sonst zulässige. -/
theorem slbg_wette_ab_18 :
    alter .wette = 18 ∧
    AustrianLawLean.SlbgWettUG.verboteneWette
      { AustrianLawLean.SlbgWettUG.musterWette with kundeMinderjaehrig := .ja } ⟨2026, 12, 30⟩ = ja := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.SlbgWettUG
