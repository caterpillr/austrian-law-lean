import AustrianLawLean.GSVG.Meldung

/-!
# Übersicht „Meldepflichten“: Erwerbstätigkeit während der Pension (§ 20 GSVG)

Zeile der Seite `site/beitraege/meldepflichten/GSVG-1.md`, gebunden an `GSVG.Meldung.anzeigeFrist`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Erwerb während der Pension binnen sieben Tagen (§ 20 GSVG) | `gsvg_erwerb_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.GSVG1

/-- § 20 Abs 1 Satz 2: Pensionsbezieher ohne Waisen melden den Erwerb binnen sieben Tagen; Waisen binnen zwei Wochen nach Satz 1. -/
theorem gsvg_erwerb_zeile :
    AustrianLawLean.GSVG.Meldung.anzeigeFrist true true true .erwerb = some (.tage 7) ∧
    AustrianLawLean.GSVG.Meldung.anzeigeFrist true false true .erwerb = some (.wochen 2) := by decide

end AustrianLawLean.Meldepflichten.GSVG1
