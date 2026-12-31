import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.OoeLWKWO.Wahl

/-!
# Übersicht „Altersgrenzen“: Wahlrecht zur Oö. Landwirtschaftskammer (§ 2 Oö LWKWO 1973)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Wahlrecht zur Oö. Landwirtschaftskammer ab 16 (§ 2 Abs 2 lit a Oö LWKWO 1973) | `ooe_lwk_wahlrecht_ab_sechzehn`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.OoeLWKWO

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | ooeLandwirtschaftskammer
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .ooeLandwirtschaftskammer => 16

def beginn : Zeile → Beginn
  | .ooeLandwirtschaftskammer => .wahltag

def thema : Zeile → Thema
  | .ooeLandwirtschaftskammer => .waehlenStaat

/-- § 2 Abs 2 lit a: Wer am Wahltag 16 wird, ist wahlberechtigt; wer erst zwei Tage nach dem Wahltag 16 wird, ist es nicht. -/
theorem ooe_lwk_wahlrecht_ab_sechzehn :
    alter .ooeLandwirtschaftskammer = 16 ∧
    AustrianLawLean.OoeLWKWO.Wahl.wahlberechtigt ⟨2010, 6, 14⟩ ⟨2026, 6, 14⟩ true false = .ja ∧
    AustrianLawLean.OoeLWKWO.Wahl.wahlberechtigt ⟨2010, 6, 16⟩ ⟨2026, 6, 14⟩ true false = .nein := by decide +kernel

end AustrianLawLean.Altersgrenzen.OoeLWKWO
