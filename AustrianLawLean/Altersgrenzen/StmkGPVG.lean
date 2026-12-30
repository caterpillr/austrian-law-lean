import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.StmkGPVG.Wahl

/-!
# Übersicht „Altersgrenzen“: Steiermark, wählbar in die Gemeinde-Personalvertretung (§ 23 Abs 3)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Steiermark, Gemeinde-Personalvertretung (§ 23 Abs 3) | `stmk_personalvertretung_alter`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.StmkGPVG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | waehlbarPersonalvertretungStmk
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .waehlbarPersonalvertretungStmk => 19

def beginn : Zeile → Beginn
  | .waehlbarPersonalvertretungStmk => .geburtstag

def thema : Zeile → Thema
  | .waehlbarPersonalvertretungStmk => .arbeit

/-- § 23 Abs 3: am Stichtag 19 Jahre vollendet; am Tag davor nicht. -/
theorem stmk_personalvertretung_alter :
    alter .waehlbarPersonalvertretungStmk = 19 ∧
    AustrianLawLean.StmkGPVG.Wahl.neunzehnJahre ⟨2008, 6, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧
    AustrianLawLean.StmkGPVG.Wahl.neunzehnJahre ⟨2008, 6, 15⟩ ⟨2027, 6, 14⟩ = .nein := by
  decide

end AustrianLawLean.Altersgrenzen.StmkGPVG
