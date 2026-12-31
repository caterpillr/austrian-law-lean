import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.FMG1999.Aufbewahrung

/-!
# Aufbewahrung von Futtermittel-Unterlagen für die Übersicht (§ 18 Abs 2 FMG 1999)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Futtermittelbetriebe (§ 18 Abs 2 FMG 1999) | `zahl_futtermittel`

namespace AustrianLawLean.Aufbewahrung.FMG1999

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | futtermittel
  deriving DecidableEq, Repr

/-- Dauer in Jahren. -/
def jahre : Zeile → Nat
  | .futtermittel => 3

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .futtermittel => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .futtermittel => .pflicht

theorem zahl_futtermittel :
    jahre .futtermittel = AustrianLawLean.FMG1999.Aufbewahrung.dauerJahre ∧ monateDazu .futtermittel = 0 := by decide

end AustrianLawLean.Aufbewahrung.FMG1999
