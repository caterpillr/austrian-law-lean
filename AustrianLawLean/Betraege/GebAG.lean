import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GebAG.Dolmetscher
import AustrianLawLean.GebAG.Sachverstaendige

/-!
# Übersicht „Beträge“: Gebühren der Dolmetscher und Sachverständigen (§§ 31, 54 GebAG)

Zeilen der Seite `site/beitraege/betraege/GebAG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Dolmetschgebühr je halbe Stunde (§ 54 Abs 1 Z 2 GebAG), Gebühr für die elektronische Übermittlung (§ 31 Abs 1a) | `zeileDolmetschen`, `zeileUebermittlung`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GebAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.GebAG.Dolmetscher (grundHundertstel)

/-- Erste, zweite und jede weitere halbe Stunde in Cent, ohne Zuschläge. -/
def dolmetschen : Jahr → List Nat
  | _ => [grundHundertstel 100 1 / 100, (grundHundertstel 100 2 - grundHundertstel 100 1) / 100,
      (grundHundertstel 100 3 - grundHundertstel 100 2) / 100]

theorem zeileDolmetschen : dolmetschen .j2026 = [4000, 3000, 2500] ∧ dolmetschen .j2027 = [4000, 3000, 2500] := by decide

/-- Gutachten samt Gebührenantrag und jede weitere notwendige Übersendung im elektronischen Rechtsverkehr, in Cent (§ 31 Abs 1a). -/
def uebermittlung : Jahr → List Nat
  | _ => [(AustrianLawLean.GebAG.Sachverstaendige.ervGebuehr (AustrianLawLean.AVG.Fristen.tagNr 2026 1 1) true 0).getD 0,
      (AustrianLawLean.GebAG.Sachverstaendige.ervGebuehr (AustrianLawLean.AVG.Fristen.tagNr 2026 1 1) false 1).getD 0]

theorem zeileUebermittlung : uebermittlung .j2026 = [1320, 230] ∧ uebermittlung .j2027 = [1320, 230] := by decide

end AustrianLawLean.Betraege.GebAG
