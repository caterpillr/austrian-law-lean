import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BgldJFG.Gesetz

/-!
# Übersicht „Altersgrenzen“: Burgenländisches Jugendförderungsgesetz

Zeilen der Seite `site/beitraege/altersgrenzen/BgldJFG.md`, gebunden an `BgldJFG.Gesetz`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Jugendförderung im Burgenland (§ 2 Bgld. JFG) | `bgld_jfg_alter`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BgldJFG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | jugendfoerderung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .jugendfoerderung => 30

def beginn : Zeile → Beginn
  | .jugendfoerderung => .umGeburtstag

def thema : Zeile → Thema
  | .jugendfoerderung => .geldPension

/-- § 2 Abs 1 Z 1: mit 28 vollendeten Jahren `ja`, mit 29 und 30 `offen`, ab 31 `nein`. -/
theorem bgld_jfg_alter :
    alter .jugendfoerderung = 30 ∧
    AustrianLawLean.BgldJFG.Gesetz.altersgrenze ⟨1996, 1, 1⟩ ⟨2024, 12, 31⟩ = .ja ∧
    AustrianLawLean.BgldJFG.Gesetz.altersgrenze ⟨1996, 1, 1⟩ ⟨2025, 1, 1⟩ = .offen ∧
    AustrianLawLean.BgldJFG.Gesetz.altersgrenze ⟨1996, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧
    AustrianLawLean.BgldJFG.Gesetz.altersgrenze ⟨1996, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide

end AustrianLawLean.Altersgrenzen.BgldJFG
