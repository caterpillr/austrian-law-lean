import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BDG.Langzeitruhestand

/-!
# Übersicht „Altersgrenzen“: Beamten-Dienstrechtsgesetz (§ 236d BDG)

Zeile der Seite `site/beitraege/altersgrenzen/BDG-7.md`, gebunden an `BDG.Langzeitruhestand`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Ruhestand nach 42 beitragsgedeckten Jahren (§ 236d BDG) | `bdg_langzeit_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BDG7

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.BDG

inductive Zeile where
  | langzeitRuhestand
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .langzeitRuhestand => 62

def beginn : Zeile → Beginn
  | .langzeitRuhestand => .monatsende

def thema : Zeile → Thema
  | .langzeitRuhestand => .geldPension

/-- § 236d Abs 1: frühestens mit Ablauf des Monats der Vollendung des 62. Lebensjahres (Geburt 15. Juni 1965: Juni 2027). -/
theorem bdg_langzeit_alter_zeile :
    alter .langzeitRuhestand = 62 ∧
    Ruhestand.fruehestensMonat ⟨1965, 6, 15⟩ (alter .langzeitRuhestand) = Ruhestand.monatsindex ⟨2027, 6, 1⟩ ∧
    Langzeitruhestand.langzeitRuhestand ⟨1965, 6, 15⟩ ⟨504, 0, 0, 0, 0, 0, 0, 0⟩ (Ruhestand.monatsindex ⟨2027, 2, 1⟩) none =
      .alterNochNichtErreicht := by decide

end AustrianLawLean.Altersgrenzen.BDG7
