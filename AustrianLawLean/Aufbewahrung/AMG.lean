import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.AMG.Qualitaetsmaengel

/-!
# Aufbewahrung der Meldungen über Qualitätsmängel für die Übersicht (§ 75q Abs 3 AMG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Originalwortlaut der Meldungen über Qualitätsmängel von Arzneimitteln, fünf Jahre (§ 75q AMG) | `zahl_qualitaetsmangel_wortlaut`

namespace AustrianLawLean.Aufbewahrung.AMG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | qualitaetsmangelMitteilung
  deriving DecidableEq, Repr

/-- Dauer in Jahren. -/
def jahre : Zeile → Nat
  | .qualitaetsmangelMitteilung => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .qualitaetsmangelMitteilung => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .qualitaetsmangelMitteilung => .pflicht

/-- Die fünf Jahre am Modell: am fünften Jahrestag der Mitteilung wird noch aufbewahrt, danach nicht mehr verlangt. -/
theorem zahl_qualitaetsmangel_wortlaut :
    jahre .qualitaetsmangelMitteilung = 5 ∧ monateDazu .qualitaetsmangelMitteilung = 0 ∧
    AustrianLawLean.AMG.Qualitaetsmaengel.aufbewahrungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = true ∧
    AustrianLawLean.AMG.Qualitaetsmaengel.aufbewahrungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = false := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.AMG
