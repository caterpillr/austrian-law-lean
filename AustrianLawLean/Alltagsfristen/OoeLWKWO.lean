import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeLWKWO.Wahl

/-!
# Berichtigung des Wählerverzeichnisses der Oö. Landwirtschaftskammer (§ 18 Abs 1 Oö LWKWO 1973)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Berichtigungsantrag zur Wahl der Oö. Landwirtschaftskammer in der Auflagefrist (§ 18 Abs 1 Oö LWKWO 1973) | `ooe_lwk_berichtigung_auflagefrist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.OoeLWKWO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Berichtigungsantrag in der Auflagefrist (§ 18 Abs 1). -/
  | berichtigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .berichtigung => .tage 14

def beginn : Zeile → Beginn
  | .berichtigung => .eintrittEreignis

def frei : Zeile → Frei
  | .berichtigung => .keine

/-- Stichtag 1. Februar 2027, Auflage ab 1. März: am 14. März (Sonntag) ist der Antrag rechtzeitig, am 15. März nicht. -/
theorem ooe_lwk_berichtigung_auflagefrist :
    dauer .berichtigung = .tage 14 ∧
    AustrianLawLean.OoeLWKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 14⟩ = some .ja ∧
    AustrianLawLean.OoeLWKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeLWKWO
