import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.ArzneibuchG.Pflichten

/-!
# Aufbewahrung der Prüfaufzeichnungen nach dem Arzneibuchgesetz für die Übersicht (§ 5 Abs 4 ArzneibuchG 2012)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Aufzeichnungen über Arzneimittelprüfungen (§ 5 Abs 4 ArzneibuchG) | `zahl_arzneibuchg_pruefaufzeichnungen`

namespace AustrianLawLean.Aufbewahrung.ArzneibuchG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.ArzneibuchG.Pflichten

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | pruefaufzeichnungen
  deriving DecidableEq, Repr

/-- Mindestens fünf Jahre. -/
def jahre : Zeile → Nat
  | .pruefaufzeichnungen => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .pruefaufzeichnungen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .pruefaufzeichnungen => .pflicht

/-- Letzte Unterschrift am 10. März 2027: aufzubewahren bis 10. März 2032. -/
theorem zahl_arzneibuchg_pruefaufzeichnungen :
    jahre .pruefaufzeichnungen = 5 ∧ monateDazu .pruefaufzeichnungen = 0 ∧
    aufbewahrungBis ⟨2027, 3, 10⟩ = ⟨2032, 3, 10⟩ := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.ArzneibuchG
