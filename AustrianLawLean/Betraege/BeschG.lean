import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BeschG.Beschussgesetz

/-!
# Übersicht „Beträge“: Beschußgesetz

Zeile der Seite `site/beitraege/betraege/BeschG.md`, Stand 30. Dezember 2026.

## Geltungsbeginn

Die Obergrenze von 218 Euro gilt seit dem 1. Jänner 2002 (§ 18, `NOR40023541`); die Stichtage der Zeile sind der 1. Jänner 2026 und 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Geldstrafe nach § 18 Abs 1 Beschußgesetz | `zeileBeschussStrafe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BeschG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Stichtag der Spalte: der 1. Jänner des Jahres. -/
def stichtag : Jahr → AustrianLawLean.Grundlagen.Datum
  | .j2026 => ⟨2026, 1, 1⟩
  | .j2027 => ⟨2027, 1, 1⟩

/-- Höchste Geldstrafe in Cent (§ 18 Abs 1 Beschußgesetz) am Stichtag der Spalte. -/
def beschussStrafe (j : Jahr) : List Nat :=
  ((AustrianLawLean.BeschG.Beschussgesetz.geldstrafeMaxEuro (stichtag j)).map (· * 100)).toList

theorem zeileBeschussStrafe : beschussStrafe .j2026 = [21800] ∧ beschussStrafe .j2027 = [21800] := by decide

end AustrianLawLean.Betraege.BeschG
