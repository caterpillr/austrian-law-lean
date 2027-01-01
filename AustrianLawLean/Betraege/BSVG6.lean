import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.PvErwerbsunfaehigkeit

/-!
# Übersicht „Beträge“: BSVG, Paket 6

Zeile der Seite `site/beitraege/betraege/BSVG-6.md`. Die Werte sind die erste Grenze des Gesamteinkommens der Anteilspension
(`ASVG.Invaliditaetspension254.grenzen`, nach `BSVG.PvErwerbsunfaehigkeit.anteilspension`).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG6

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Gesamteinkommen in Cent je Monat, bis zu dem die Erwerbsunfähigkeitspension nicht gekürzt wird (§ 123 Abs 6 BSVG). -/
def anteilspensionGrenzeBsvg (j : Jahr) : List Nat :=
  [((ASVG.Invaliditaetspension254.grenzen (jahr j)).map (·.erste)).getD 0]

theorem zeileAnteilspensionGrenzeBsvg : anteilspensionGrenzeBsvg .j2026 = [159999] ∧ anteilspensionGrenzeBsvg .j2027 = [165439] := by decide

end AustrianLawLean.Betraege.BSVG6
