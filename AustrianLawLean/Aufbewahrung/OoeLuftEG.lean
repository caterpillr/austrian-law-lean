import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.OoeLuftEG.Inspektion

/-!
# Aufbewahrung des Inspektionsberichts in Oberösterreich für die Übersicht (§ 29a Abs 7 Oö. LuftEG 2002)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Inspektionsbericht der Heizung in Oberösterreich (§ 29a Abs 7 Oö. LuftEG 2002) | `zahl_ooelufteg_bericht`

namespace AustrianLawLean.Aufbewahrung.OoeLuftEG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.OoeLuftEG.Inspektion

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | pruefbericht
  deriving DecidableEq, Repr

/-- Eine Zahl von Jahren nennt das Gesetz nicht. -/
def jahre : Zeile → Nat
  | .pruefbericht => 0

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .pruefbericht => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .pruefbericht => .pflicht

/-- Aufzuheben bis zur nächsten Inspektion, nicht, wenn das Ergebnis in der Datenbank stehen muss. -/
theorem zahl_ooelufteg_bericht :
    jahre .pruefbericht = 0 ∧ monateDazu .pruefbericht = 0 ∧
    berichtAufzubewahren false ⟨2030, 5, 1⟩ ⟨2030, 5, 1⟩ = .ja ∧
    berichtAufzubewahren true ⟨2030, 5, 1⟩ ⟨2027, 5, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.OoeLuftEG
