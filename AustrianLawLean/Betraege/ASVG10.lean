import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.ASVG.Witwenpensionsausmass264
import AustrianLawLean.ASVG.Kinderzuschuss262

/-!
# Übersicht „Beträge“: ASVG, Paket 10

Zeilen der Seite `site/beitraege/betraege/ASVG-10.md`, Stand 29. Dezember 2026. Jede Zeile ist der Aufruf einer Funktion eines Fachmoduls.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.ASVG10

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Schutzbetrag der Witwen- und Witwerpension je Monat in Cent (§ 264 Abs 6 ASVG). -/
def witwenSchutzbetrag : Jahr → List Nat
  | .j2026 => (ASVG.Witwenpensionsausmass264.schutzbetrag 2026).toList
  | .j2027 => (ASVG.Witwenpensionsausmass264.schutzbetrag 2027).toList

theorem zeileWitwenSchutzbetrag : witwenSchutzbetrag .j2026 = [261670] ∧ witwenSchutzbetrag .j2027 = [270567] := by decide

/-- Kinderzuschuss zur Pension je Kind und Monat in Cent (§ 262 Abs 2 ASVG). -/
def pensionsKinderzuschuss : Jahr → List Nat
  | _ => [ASVG.Kinderzuschuss262.betrag]

theorem zeileKinderzuschuss : pensionsKinderzuschuss .j2026 = [2907] ∧ pensionsKinderzuschuss .j2027 = [2907] := by decide

end AustrianLawLean.Betraege.ASVG10
