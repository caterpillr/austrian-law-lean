import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.ForstG.Waldbrandkosten

/-!
# Übersicht „Beträge“: Waldbrand-Pauschaltarife (§ 41a ForstG, BGBl. II Nr. 401/2023)

Zeile der Seite `site/beitraege/betraege/ForstG.md`, Stand 31. Dezember 2026. Die Tarife nennt die Verordnung in Euro ohne Anpassung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Waldbrand-Pauschaltarife je Waldbrand | `zeileWaldbrandPauschale`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.ForstG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ForstG.Waldbrandkosten

/-- Je Waldbrand in Cent: Kleinbrand normal und erschwert; Mittelbrand bis 24 h, über 24 h, über 48 h (jeweils normal und
erschwert); Großbrand bis 48 h und über 48 h (jeweils normal und erschwert). -/
def waldbrandPauschale : Jahr → List Nat
  | _ => [tarifCent .klein .bisEinTag false, tarifCent .klein .bisEinTag true,
      tarifCent .mittel .bisEinTag false, tarifCent .mittel .bisEinTag true,
      tarifCent .mittel .ueberEinTag false, tarifCent .mittel .ueberEinTag true,
      tarifCent .mittel .ueberZweiTage false, tarifCent .mittel .ueberZweiTage true,
      tarifCent .gross .bisEinTag false, tarifCent .gross .bisEinTag true,
      tarifCent .gross .ueberZweiTage false, tarifCent .gross .ueberZweiTage true].filterMap id

theorem zeileWaldbrandPauschale : waldbrandPauschale .j2026 = [120000, 240000, 500000, 900000, 2400000, 4800000, 3600000, 7200000, 2400000, 4800000, 3600000, 7200000] ∧ waldbrandPauschale .j2027 = [120000, 240000, 500000, 900000, 2400000, 4800000, 3600000, 7200000, 2400000, 4800000, 3600000, 7200000] := by decide

end AustrianLawLean.Betraege.ForstG
