import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.WeinGFormularV.Formblaetter

/-!
# Formblätter für Weintransporte für die Übersicht der Aufbewahrung (§ 4 Abs 8 Weingesetz-Formularverordnung)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Formblätter für Weintransporte, sieben Jahre (§ 4 Abs 8) | `zahl_wein_formblaetter`

set_option autoImplicit false

namespace AustrianLawLean.Aufbewahrung.WeinGFormularV

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.WeinGFormularV.Formblaetter

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | formblaetter
  deriving DecidableEq, Repr

def jahre : Zeile → Nat
  | .formblaetter => 7

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .formblaetter => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .formblaetter => .pflicht

/-- Ausgabe am 1. Juni 2027: bis 31. Dezember 2034 aufzuheben, ab 1. Jänner 2035 nicht mehr nach dieser Bestimmung. -/
theorem zahl_wein_formblaetter :
    jahre .formblaetter = 7 ∧ monateDazu .formblaetter = 0 ∧
      aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2034, 12, 31⟩ = .nein ∧
      aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2035, 1, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.WeinGFormularV
