import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.KvKostenanteil
import AustrianLawLean.BSVG.KvMutterschaft

/-!
# Übersicht „Beträge“: BSVG, Paket 4

Zeilen der Seite `site/beitraege/betraege/BSVG-4.md`: Behandlungsbeitrag (§ 80 Abs 2 BSVG) und Wochengeld je Tag (§ 98
Abs 5 BSVG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Behandlungsbeitrag und Wochengeld der Bauernversicherung (§§ 80, 98 BSVG) | `bsvg4_betraege_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG4

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Behandlungsbeitrag in Cent, wie im Modell. -/
def behandlungsbeitrag : Jahr → List Nat
  | .j2026 => [1336]
  | .j2027 => [1397]

/-- Wochengeld je Tag in Cent, wie im Modell. -/
def wochengeld : Jahr → List Nat
  | .j2026 => [7218]
  | .j2027 => [7463]

/-- Die Zeilenwerte sind die des Modells. -/
theorem bsvg4_betraege_wie_modell :
    AustrianLawLean.BSVG.KvKostenanteil.behandlungsbeitrag 2026 = some 1336 ∧
    AustrianLawLean.BSVG.KvKostenanteil.behandlungsbeitrag 2027 = some 1397 ∧
    AustrianLawLean.BSVG.KvMutterschaft.wochengeldTag 2026 = some 7218 ∧
    AustrianLawLean.BSVG.KvMutterschaft.wochengeldTag 2027 = some 7463 := by decide

theorem zeileBehandlungsbeitrag : behandlungsbeitrag .j2026 = [1336] ∧ behandlungsbeitrag .j2027 = [1397] := by decide

theorem zeileWochengeld : wochengeld .j2026 = [7218] ∧ wochengeld .j2027 = [7463] := by decide

end AustrianLawLean.Betraege.BSVG4
