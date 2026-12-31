import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BaeckAG.Verwaltung

/-!
# Übersicht „Altersgrenzen“: Bäckerlehrlinge

Zeilen der Seite `site/beitraege/altersgrenzen/BaeckAG.md`, gebunden an `BaeckAG.Verwaltung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Bäckerlehrlinge ab 4 Uhr (§ 8 BäckAG) | `baeckag_frueh_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BaeckAG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | lehrlingFrueh
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .lehrlingFrueh => 15

def beginn : Zeile → Beginn
  | .lehrlingFrueh => .geburtstag

def thema : Zeile → Thema
  | .lehrlingFrueh => .arbeit

/-- § 8: Am 15. Geburtstag ist der frühe Beginn zulässig, am Tag davor nicht. -/
theorem baeckag_frueh_alter_zeile :
    alter .lehrlingFrueh = 15 ∧
    AustrianLawLean.BaeckAG.lehrlingFruehbeginn ⟨2011, 12, 30⟩ ⟨2026, 12, 30⟩ true true false false 240 = some .zulaessig ∧
    AustrianLawLean.BaeckAG.lehrlingFruehbeginn ⟨2011, 12, 30⟩ ⟨2026, 12, 29⟩ true true false false 240 = some .unzulaessig := by decide

end AustrianLawLean.Altersgrenzen.BaeckAG
