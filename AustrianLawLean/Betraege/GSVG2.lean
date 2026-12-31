import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Übersicht „Beträge“: GSVG, Paket 2

Zeile der Seite `site/beitraege/betraege/GSVG-2.md`. Die Aufrufe sind `GSVG.Beitragsgrundlage.hbgMonat2026` und
`GSVG.Beitragsgrundlage.hbgMonat2027`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG2

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Höchstbeitragsgrundlage der Selbständigen je Monat in Cent (§ 48 GSVG). -/
def hoechstbeitragsgrundlageGsvg : Jahr → List Nat
  | .j2026 => [(GSVG.Beitragsgrundlage.hbgMonat2026)]
  | .j2027 => [(GSVG.Beitragsgrundlage.hbgMonat2027 ASVG.Beitragsgrundlage.aufwertungszahl2027)]

theorem zeileHoechstbeitragsgrundlageGsvg : hoechstbeitragsgrundlageGsvg .j2026 = [808500] ∧ hoechstbeitragsgrundlageGsvg .j2027 = [864500] := by decide

end AustrianLawLean.Betraege.GSVG2
