import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.TirBSFG.Fortbildung

/-!
# Übersicht „Altersgrenzen“: Fortbildung der Tiroler Bergsportführer

Zeilen der Seite `site/beitraege/altersgrenzen/TirBSFG.md`, gebunden an `TirBSFG.Fortbildung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Tiroler Berg- und Schiführer und Sportkletterlehrer ab 65 (§§ 13, 25j TBSFG) | `tirbsfg_fortbildung_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.TirBSFG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | fortbildungEnde
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .fortbildungEnde => 65

def beginn : Zeile → Beginn
  | .fortbildungEnde => .geburtstag

def thema : Zeile → Thema
  | .fortbildungEnde => .arbeit

/-- §§ 13 Abs 4, 25j Abs 4: Am 65. Geburtstag befreit, am Tag davor nicht. -/
theorem tirbsfg_fortbildung_alter_zeile :
    alter .fortbildungEnde = 65 ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .bergUndSchifuehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .sportkletterlehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .bergUndSchifuehrer ⟨1961, 3, 2⟩ ⟨2026, 3, 1⟩ = false := by decide

end AustrianLawLean.Altersgrenzen.TirBSFG
