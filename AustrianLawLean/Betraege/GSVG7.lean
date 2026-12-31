import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.PvAusgleichszulage
import AustrianLawLean.GSVG.PvGesundheitsvorsorge

/-!
# Übersicht „Beträge“: GSVG, Paket 7

Zeilen der Seite `site/beitraege/betraege/GSVG-7.md`: das angenommene Einkommen des Partners ohne Nachweis (§ 151 Abs 4) und die
Einkommensgrenze für Angehörige beim Familiengeld (§ 170 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG7

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG.Beitragsgrundlage (hbgTag2026 hbgTag2027)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Angenommenes Einkommen des Partners in Cent je Monat (§ 151 Abs 4 GSVG). -/
def partnerEinkommenOhneNachweisGsvg (j : Jahr) : List Nat :=
  [GSVG.PvAusgleichszulage.partnerEinkommen none (match j with | .j2026 => hbgTag2026 | .j2027 => hbgTag2027)]

theorem zeilePartnerEinkommenOhneNachweisGsvg : partnerEinkommenOhneNachweisGsvg .j2026 = [808500] ∧ partnerEinkommenOhneNachweisGsvg .j2027 = [864500] := by decide

/-- Einkommensgrenze eines Angehörigen beim Familiengeld in Cent je Monat (§ 170 Abs 5 GSVG). -/
def familiengeldGrenzeGsvg (j : Jahr) : List Nat := [(GSVG.PvGesundheitsvorsorge.grenzeAngehoerige (jahr j)).getD 0]

theorem zeileFamiliengeldGrenzeGsvg : familiengeldGrenzeGsvg .j2026 = [70874] ∧ familiengeldGrenzeGsvg .j2027 = [74134] := by decide

end AustrianLawLean.Betraege.GSVG7
