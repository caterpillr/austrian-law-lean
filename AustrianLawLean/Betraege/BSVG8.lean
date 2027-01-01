import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.UvGeld

/-!
# Übersicht „Beträge“: BSVG, Paket 8

Zeilen der Seite `site/beitraege/betraege/BSVG-8.md`: Versehrtengeld je Tag (§ 149g Abs 2) und feste Bemessungsgrundlage der
Unfallversicherung (§ 148f Abs 1).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Unfallversicherung der Bauern (§§ 148f, 149g BSVG) | `zeileVersehrtengeldBsvg`, `zeileBemessungsgrundlageUvBsvg`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG8

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Versehrtengeld je Tag in Cent (§ 149g Abs 2 BSVG). -/
def versehrtengeldBsvg (j : Jahr) : List Nat := [(BSVG.UvGeld.tagsatz (jahr j)).getD 0]

theorem zeileVersehrtengeldBsvg : versehrtengeldBsvg .j2026 = [1583] ∧ versehrtengeldBsvg .j2027 = [1637] := by decide

/-- Bemessungsgrundlage nach § 148f Abs 1 BSVG in Cent je Jahr. -/
def bemessungsgrundlageUvBsvg (j : Jahr) : List Nat := [((BSVG.UvRente.betraege148f (jahr j)).map (·.1)).getD 0]

theorem zeileBemessungsgrundlageUvBsvg : bemessungsgrundlageUvBsvg .j2026 = [2685014] ∧ bemessungsgrundlageUvBsvg .j2027 = [2776304] := by decide

end AustrianLawLean.Betraege.BSVG8
