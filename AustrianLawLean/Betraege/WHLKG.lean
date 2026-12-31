import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.WHLKG.Strafen

/-!
# Übersicht „Beträge“: Wiener Heizungsgesetz

Zeile der Seite `site/beitraege/betraege/WHLKG.md`, Stand 30. Dezember 2026.

## Geltungsbeginn

Die Obergrenze von 21 000 Euro gilt seit dem 19. Dezember 2017 (§ 34 Abs 2); die Stichtage der Zeile sind der 1. Jänner 2026 und 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Geldstrafe nach § 34 Abs 2 WHLKG | `zeileWhlkgStrafe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.WHLKG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Stichtag der Spalte: der 1. Jänner des Jahres. -/
def stichtag : Jahr → AustrianLawLean.Grundlagen.Datum
  | .j2026 => ⟨2026, 1, 1⟩
  | .j2027 => ⟨2027, 1, 1⟩

/-- Höchste Geldstrafe in Cent (§ 34 Abs 2) am Stichtag der Spalte. -/
def whlkgStrafe (j : Jahr) : List Nat :=
  ((AustrianLawLean.WHLKG.Strafen.strafrahmen (stichtag j)).map (·.geldHoechstCent)).toList

theorem zeileWhlkgStrafe : whlkgStrafe .j2026 = [2100000] ∧ whlkgStrafe .j2027 = [2100000] := by decide

end AustrianLawLean.Betraege.WHLKG
