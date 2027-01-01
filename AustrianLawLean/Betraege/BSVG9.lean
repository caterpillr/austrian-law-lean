import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.PvGesundheitsvorsorge

/-!
# Übersicht „Beträge“: BSVG, Paket 9

Zeile der Seite `site/beitraege/betraege/BSVG-9.md`: Einkommensgrenze eines Angehörigen beim Familiengeld (§ 162 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Familiengeld bei Kur der Bauern (§ 162 BSVG) | `zeileFamiliengeldGrenzeBsvg`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG9

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Höchstes Einkommen eines Angehörigen in Cent je Monat, bei dem er für das Familiengeld zählt (§ 162 Abs 5 BSVG). -/
def familiengeldGrenzeBsvg (j : Jahr) : List Nat :=
  [(GSVG.PvGesundheitsvorsorge.grenzeAngehoerige (jahr j)).getD 0]

theorem zeileFamiliengeldGrenzeBsvg : familiengeldGrenzeBsvg .j2026 = [70874] ∧ familiengeldGrenzeBsvg .j2027 = [74134] := by decide

/-- Dieselbe Grenze gilt in der Regel des § 162 BSVG. -/
theorem familiengeld_grenze_wie_im_modul : BSVG.PvGesundheitsvorsorge.angehoerigerZaehlt 2027 74134 true = some true := by decide

end AustrianLawLean.Betraege.BSVG9
