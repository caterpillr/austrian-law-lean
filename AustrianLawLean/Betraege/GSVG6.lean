import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.PvErwerbsunfaehigkeit

/-!
# Übersicht „Beträge“: GSVG, Paket 6

Zeile der Seite `site/beitraege/betraege/GSVG-6.md`. Die Werte sind die erste Grenze des Gesamteinkommens der Anteilspension
(`ASVG.Invaliditaetspension254.grenzen`, nach `GSVG.PvErwerbsunfaehigkeit.anteilspension`).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG6

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Gesamteinkommen in Cent je Monat, bis zu dem die Erwerbsunfähigkeitspension nicht gekürzt wird (§ 132 Abs 6 GSVG). -/
def anteilspensionGrenzeGsvg (j : Jahr) : List Nat :=
  [((ASVG.Invaliditaetspension254.grenzen (jahr j)).map (·.erste)).getD 0]

theorem zeileAnteilspensionGrenzeGsvg : anteilspensionGrenzeGsvg .j2026 = [159999] ∧ anteilspensionGrenzeGsvg .j2027 = [165439] := by decide

end AustrianLawLean.Betraege.GSVG6
