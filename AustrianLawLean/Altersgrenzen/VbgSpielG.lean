import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.VbgSpielG.Bewilligung

/-!
# Übersicht ‚Altersgrenzen‘: Bewilligung für einen Spielapparat in Vorarlberg

Zeile der Seite `site/beitraege/altersgrenzen/VbgSpielG.md`, gebunden an `VbgSpielG.Bewilligung.achtzehnVollendet` (am Vortag des 18. Geburtstags `offen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Bewilligung für einen Spielapparat in Vorarlberg ab 18 (§ 2 Abs 2 Z 2 Spielapparategesetz) | `vbgspielg_bewilligung_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.VbgSpielG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | bewilligung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .bewilligung => 18

def beginn : Zeile → Beginn
  | .bewilligung => .geburtstag

def thema : Zeile → Thema
  | .bewilligung => .arbeit

/-- § 2 Abs 2 Z 2: am 18. Geburtstag alt genug, zwei Tage davor nicht. -/
theorem vbgspielg_bewilligung_zeile :
    alter .bewilligung = 18 ∧
    AustrianLawLean.VbgSpielG.Bewilligung.achtzehnVollendet ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = .ja ∧
    AustrianLawLean.VbgSpielG.Bewilligung.achtzehnVollendet ⟨2008, 6, 15⟩ ⟨2026, 6, 13⟩ = .nein := by decide

end AustrianLawLean.Altersgrenzen.VbgSpielG
