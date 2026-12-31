import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.KvGeld

/-!
# Übersicht „Beträge“: GSVG, Paket 3

Zeilen der Seite `site/beitraege/betraege/GSVG-3.md`. Die Aufrufe sind `GSVG.KvGeld.wochengeldTag` und
`GSVG.KvGeld.unterstuetzungTag`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG3

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Wochengeld der Selbständigen je Tag in Cent (§ 102a Abs 5 GSVG). -/
def wochengeldGsvg : Jahr → List Nat
  | .j2026 => [(GSVG.KvGeld.wochengeldTag 2026).getD 0]
  | .j2027 => [(GSVG.KvGeld.wochengeldTag 2027).getD 0]

theorem zeileWochengeldGsvg : wochengeldGsvg .j2026 = [7218] ∧ wochengeldGsvg .j2027 = [7463] := by decide

/-- Unterstützungsleistung bei langer Krankheit je Tag in Cent (§ 104a Abs 1 GSVG). -/
def unterstuetzungGsvg : Jahr → List Nat
  | .j2026 => [(GSVG.KvGeld.unterstuetzungTag 2026).getD 0]
  | .j2027 => [(GSVG.KvGeld.unterstuetzungTag 2027).getD 0]

theorem zeileUnterstuetzungGsvg : unterstuetzungGsvg .j2026 = [4004] ∧ unterstuetzungGsvg .j2027 = [4140] := by decide

end AustrianLawLean.Betraege.GSVG3
