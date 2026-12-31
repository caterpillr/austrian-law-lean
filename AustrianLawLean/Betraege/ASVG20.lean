import AustrianLawLean.ASVG.NsVerfolgte500
import AustrianLawLean.Betraege.Uebersicht

/-!
# Beträge aus dem ASVG für die Übersicht (§ 502 Abs 4 ASVG)

Beitrag je Monat der Auswanderung für die Nachentrichtung nach den §§ 500 ff ASVG; die Werte kommen aus `ASVG.NsVerfolgte500`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Nachentrichtung je Auswanderungsmonat (§ 502 Abs 4 ASVG) | `zeileAsvgNachentrichtung`

namespace AustrianLawLean.Betraege.ASVG20

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG.NsVerfolgte500 (beitragJeMonatCent)

/-- Beitrag je Auswanderungsmonat in Cent. -/
def asvgNachentrichtung : Jahr → List Nat
  | .j2026 => (beitragJeMonatCent 2026).toList
  | .j2027 => (beitragJeMonatCent 2027).toList

theorem zeileAsvgNachentrichtung : asvgNachentrichtung .j2026 = [4745] ∧ asvgNachentrichtung .j2027 = [4963] := by decide

end AustrianLawLean.Betraege.ASVG20
