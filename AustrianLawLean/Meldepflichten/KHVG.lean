import AustrianLawLean.KHVG.Direktanspruch

/-!
# Übersicht „Meldepflichten“: Unfall bei der fremden Versicherung melden

Zeile der Seite `site/beitraege/meldepflichten/KHVG.md` (§ 29 KHVG), gebunden an `KHVG.Direktanspruch.anzeigeFristWochen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Unfall binnen vier Wochen der fremden Versicherung melden (§ 29 KHVG) | `khvg_fremde_versicherung_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KHVG

/-- § 29 Abs 1: vier Wochen ab Kenntnis von der Person des Versicherers. -/
theorem khvg_fremde_versicherung_melden :
    AustrianLawLean.KHVG.Direktanspruch.anzeigeFristWochen = 4 := by decide

end AustrianLawLean.Meldepflichten.KHVG
