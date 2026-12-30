import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.RPflG.Verlassenschaft
import AustrianLawLean.RPflG.Wirkungskreis

/-!
# Übersicht „Beträge“: Rechtspflegergesetz

Zeilen der Seite `site/beitraege/betraege/RPflG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Wertgrenzen der Richterzuständigkeit (§§ 18, 19 RPflG) | `zeileVerlassenschaft`, `zeileVermoegen`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.RPflG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Wertgrenze der Verlassenschaft in Cent (§ 18 Abs 2 Z 1 lit a RPflG). -/
def verlassenschaft : Jahr → List Nat
  | _ => [AustrianLawLean.RPflG.Verlassenschaft.wertgrenzeCent]

theorem zeileVerlassenschaft : verlassenschaft .j2026 = [20000000] ∧ verlassenschaft .j2027 = [20000000] := by decide

/-- Wertgrenze der Vermögensüberwachung in Cent (§ 19 Abs 2 Z 4 RPflG). -/
def vermoegen : Jahr → List Nat
  | _ => [AustrianLawLean.RPflG.Wirkungskreis.vermoegensgrenzeCent]

theorem zeileVermoegen : vermoegen .j2026 = [15000000] ∧ vermoegen .j2027 = [15000000] := by decide

end AustrianLawLean.Betraege.RPflG
