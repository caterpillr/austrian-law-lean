import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.SbgPSMG.Aufzeichnungen

/-!
# Aufbewahrung der Salzburger Spritzaufzeichnungen für die Übersicht (§ 3a Abs 1 Sbg. PflSchMG 2014)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Spritzaufzeichnungen in Salzburg | `zahl_sbgpsmg_aufzeichnungen`

namespace AustrianLawLean.Aufbewahrung.SbgPSMG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | spritzaufzeichnungen
  deriving DecidableEq, Repr

/-- Jahre der Aufbewahrung. -/
def jahre : Zeile → Nat
  | .spritzaufzeichnungen => 3

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .spritzaufzeichnungen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .spritzaufzeichnungen => .pflicht

/-- Spritzaufzeichnungen: drei Jahre ab der Verwendung. -/
theorem zahl_sbgpsmg_aufzeichnungen :
    jahre .spritzaufzeichnungen = 3 ∧ monateDazu .spritzaufzeichnungen = 0 ∧ art .spritzaufzeichnungen = .pflicht ∧
    AustrianLawLean.SbgPSMG.Aufzeichnungen.sbgAufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 1⟩ = .ja ∧
    AustrianLawLean.SbgPSMG.Aufzeichnungen.sbgAufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.SbgPSMG
