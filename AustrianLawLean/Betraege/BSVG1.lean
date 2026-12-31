import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.Pflicht
import AustrianLawLean.BSVG.Ausnahmen

/-!
# Übersicht „Beträge“: BSVG, Paket 1

Zeilen der Seite `site/beitraege/betraege/BSVG-1.md`: Einheitswertgrenzen nach § 2 Abs 2 und § 3 Abs 2 BSVG.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG1

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Einheitswertgrenze der Kranken- und Pensionsversicherung in Cent (§ 2 Abs 2 BSVG). -/
def einheitswertKvPv : Jahr → List Nat
  | .j2026 => [150000]
  | .j2027 => [150000]

/-- Einheitswertgrenze der Unfallversicherung in Cent (§ 3 Abs 2 BSVG). -/
def einheitswertUv : Jahr → List Nat
  | .j2026 => [15000]
  | .j2027 => [15000]

theorem zeileEinheitswertKvPv : einheitswertKvPv .j2026 = [150000] ∧ einheitswertKvPv .j2027 = [150000] := by decide

theorem zeileEinheitswertUv : einheitswertUv .j2026 = [15000] ∧ einheitswertUv .j2027 = [15000] := by decide

/-- Die Grenzen der Zeilen sind die der Funktionen: am Betrag ja, einen Euro darunter ohne Lebensunterhalt nein. -/
theorem grenzen_wie_modell :
    BSVG.Pflicht.einheitswertGrenze (some (150000 / 100)) .nein false = .ja ∧
    BSVG.Pflicht.einheitswertGrenze (some (150000 / 100 - 1)) .nein false = .nein ∧
    BSVG.Ausnahmen.uvGrenze (.festgestellt (15000 / 100)) .nein false false = .ja ∧
    BSVG.Ausnahmen.uvGrenze (.festgestellt (15000 / 100 - 1)) .nein false false = .nein := by decide

end AustrianLawLean.Betraege.BSVG1
