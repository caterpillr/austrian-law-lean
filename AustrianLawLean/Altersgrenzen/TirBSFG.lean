import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.TirBSFG.Befugnisse
import AustrianLawLean.TirBSFG.Fortbildung
import AustrianLawLean.TirBSFG.Verleihung
import AustrianLawLean.TirBSFG.Ausbildung

/-!
# Übersicht ‚Altersgrenzen‘: Sportkletterlehreranwärter und Fortbildung der Tiroler Bergsportführer

Zeilen der Seite `site/beitraege/altersgrenzen/TirBSFG.md`, gebunden an `TirBSFG.Befugnisse`, `TirBSFG.Fortbildung`, `TirBSFG.Verleihung` und `TirBSFG.Ausbildung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Tiroler Berg- und Schiführer und Sportkletterlehrer ab 65 (§§ 13, 25j TBSFG) und Sportkletterlehreranwärter ab 18 (§ 25d TBSFG) | `tirbsfg_sportanwaerter_alter_zeile`, `tirbsfg_fortbildung_alter_zeile`, `tirbsfg_befugnisse_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.TirBSFG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | sportanwaerter
  | fortbildungEnde
  | befugnisse
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .sportanwaerter => 18
  | .fortbildungEnde => 65
  | .befugnisse => 18

def beginn : Zeile → Beginn
  | .sportanwaerter => .geburtstag
  | .fortbildungEnde => .geburtstag
  | .befugnisse => .geburtstag

def thema : Zeile → Thema
  | .sportanwaerter => .arbeit
  | .fortbildungEnde => .arbeit
  | .befugnisse => .arbeit

/-- § 25d Abs 1: Am 18. Geburtstag alt genug, am Tag davor nicht. -/
theorem tirbsfg_sportanwaerter_alter_zeile :
    alter .sportanwaerter = 18 ∧
    AustrianLawLean.TirBSFG.Befugnisse.sportkletterAnwaerter ⟨2026, 6, 15⟩ ⟨2008, 6, 15⟩ .ja .ja true true = .nichtAusgeschlossen ∧
    AustrianLawLean.TirBSFG.Befugnisse.sportkletterAnwaerter ⟨2026, 6, 14⟩ ⟨2008, 6, 15⟩ .ja .ja true true = .ausgeschlossen := by decide

/-- §§ 13 Abs 4, 25j Abs 4: Am 65. Geburtstag befreit, am Tag davor nicht. -/
theorem tirbsfg_fortbildung_alter_zeile :
    alter .fortbildungEnde = 65 ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .bergUndSchifuehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .sportkletterlehrer ⟨1961, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    AustrianLawLean.TirBSFG.Fortbildung.altersbefreit .bergUndSchifuehrer ⟨1961, 3, 2⟩ ⟨2026, 3, 1⟩ = false := by decide

/-- §§ 16, 18, 21, 23, 25b: Befugnis und Lehrgang ab 18, am Tag davor nicht. -/
theorem tirbsfg_befugnisse_alter_zeile :
    alter .befugnisse = 18 ∧
    AustrianLawLean.TirBSFG.Verleihung.schluchtenfuehrer
      { AustrianLawLean.TirBSFG.Befugnis.musterAntrag with geburtstag := ⟨2008, 6, 1⟩ } = .offen ∧
    AustrianLawLean.TirBSFG.Verleihung.sportkletterlehrer
      { AustrianLawLean.TirBSFG.Befugnis.musterAntrag with geburtstag := ⟨2008, 6, 2⟩ } = .ausgeschlossen ∧
    AustrianLawLean.TirBSFG.Ausbildung.lehrgang .bergwanderfuehrer
      { AustrianLawLean.TirBSFG.Ausbildung.musterBewerber with geburtstag := ⟨2008, 6, 1⟩ } = .keinHindernis ∧
    AustrianLawLean.TirBSFG.Ausbildung.lehrgang .bergwanderfuehrer
      { AustrianLawLean.TirBSFG.Ausbildung.musterBewerber with geburtstag := ⟨2008, 6, 2⟩ } ≠ .keinHindernis := by decide +kernel

end AustrianLawLean.Altersgrenzen.TirBSFG
