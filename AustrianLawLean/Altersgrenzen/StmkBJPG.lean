import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.StmkBJPG.Zulassung

/-!
# Übersicht „Altersgrenzen“: Berufsjägerprüfung in der Steiermark (§ 2 Z 1 Berufsjägerprüfungsgesetz)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Berufsjägerprüfung in der Steiermark ab 18 (§ 2 Z 1) | `stmk_berufsjaeger_ab_achtzehn`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.StmkBJPG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | stmkBerufsjaeger
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .stmkBerufsjaeger => 18

def beginn : Zeile → Beginn
  | .stmkBerufsjaeger => .geburtstag

def thema : Zeile → Thema
  | .stmkBerufsjaeger => .arbeit

/-- § 2 Z 1: am 18. Geburtstag ist das 18. Lebensjahr vollendet (Lesart), am Tag davor nicht. -/
theorem stmk_berufsjaeger_ab_achtzehn :
    alter .stmkBerufsjaeger = 18 ∧
    AustrianLawLean.StmkBJPG.achtzehnVollendet ⟨2009, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧
    AustrianLawLean.StmkBJPG.achtzehnVollendet ⟨2009, 5, 10⟩ ⟨2027, 5, 9⟩ = false := by decide +kernel

end AustrianLawLean.Altersgrenzen.StmkBJPG
