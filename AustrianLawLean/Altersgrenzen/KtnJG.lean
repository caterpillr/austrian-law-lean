import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.KtnJG.Pacht

/-!
# Übersicht „Altersgrenzen“: Jagdpacht in Kärnten (§ 18 Abs 1 lit c K-JG)

Zeile der Seite `site/beitraege/altersgrenzen/KtnJG.md`. Sie ist an `KtnJG.Pacht.geeignet` gebunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Altersgrenzen: Kärnten, Jagdpacht ab 21 (§ 18 K-JG) | `ktnjg_pacht_ab_21`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.KtnJG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | jagdPacht
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .jagdPacht => 21

def beginn : Zeile → Beginn
  | .jagdPacht => .geburtstag

def thema : Zeile → Thema
  | .jagdPacht => .freizeit

/-- § 18 Abs 1 lit c: Am Tag vor dem 21. Geburtstag fehlt die Eignung, am Geburtstag nicht mehr. -/
theorem ktnjg_pacht_ab_21 :
    KtnJG.Pacht.geeignet ⟨2006 + alter .jagdPacht, 5, 9⟩ false
      { KtnJG.Pacht.musterBewerber with geburt := ⟨2006, 5, 10⟩ } = some .nein ∧
    KtnJG.Pacht.geeignet ⟨2006 + alter .jagdPacht, 5, 10⟩ false
      { KtnJG.Pacht.musterBewerber with geburt := ⟨2006, 5, 10⟩ } = some .ja := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.KtnJG
