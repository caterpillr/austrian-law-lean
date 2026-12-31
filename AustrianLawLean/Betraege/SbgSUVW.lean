import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgSUVW.Wohnen

/-!
# Höchstzulässiger Wohnungsaufwand in der Stadt Salzburg für die Übersicht (§ 1 Abs 2 SUV-Wohnen)

Eine und zwei Personen, vollständig ausgestattete Wohnung, ohne Fall des § 4 Abs 2.

## Geltungsbeginn

Die Tabelle gilt in dieser Fassung ab dem Bedarfsmonat Jänner 2023 (§ 7 Abs 2); für frühere Monate gibt `SbgSUVW.Wohnen.hoechstWohnungsaufwand`
keinen Betrag (`none`). Die Übersicht zeigt nur 2026 und 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Salzburg, höchstzulässiger Wohnungsaufwand (§ 1 Abs 2 SUV-Wohnen) | `zeileWohnungsaufwandStadtSalzburg`

namespace AustrianLawLean.Betraege.SbgSUVW

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.SbgSUVW.Wohnen

/-- § 1 Abs 2: Stadt Salzburg, eine und zwei Personen, in Cent. -/
def wohnungsaufwandStadtSalzburg : Jahr → List Nat
  | .j2026 => [hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2026, 1, 1⟩ true false 0,
      hoechstWohnungsaufwand .stadtSalzburg 2 ⟨2026, 1, 1⟩ true false 0].filterMap id
  | .j2027 => [hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2027, 1, 1⟩ true false 0,
      hoechstWohnungsaufwand .stadtSalzburg 2 ⟨2027, 1, 1⟩ true false 0].filterMap id

theorem zeileWohnungsaufwandStadtSalzburg : wohnungsaufwandStadtSalzburg .j2026 = [66000, 78000] ∧ wohnungsaufwandStadtSalzburg .j2027 = [66000, 78000] := by decide

end AustrianLawLean.Betraege.SbgSUVW
