import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Übersicht „Beträge“: GSVG, Paket 1

Zeile der Seite `site/beitraege/betraege/GSVG-1.md`. Der Aufruf ist `GSVG.Beitragsgrundlage.jahresgrenze`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG1

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Versicherungsgrenze der Neuen Selbständigen je Jahr in Cent (§ 4 Abs 1 Z 5 GSVG). -/
def versicherungsgrenzeNeue : Jahr → List Nat
  | .j2026 => [(GSVG.Beitragsgrundlage.jahresgrenze GSVG.Beitragsgrundlage.mindest2026)]
  | .j2027 => [(GSVG.Beitragsgrundlage.jahresgrenze GSVG.Beitragsgrundlage.mindest2027)]

theorem zeileVersicherungsgrenzeNeue : versicherungsgrenzeNeue .j2026 = [661320] ∧ versicherungsgrenzeNeue .j2027 = [661320] := by decide

end AustrianLawLean.Betraege.GSVG1
