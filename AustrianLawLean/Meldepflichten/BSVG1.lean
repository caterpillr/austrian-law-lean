import AustrianLawLean.BSVG.Meldung

/-!
# Übersicht „Meldepflichten“: Bauernversicherung (§§ 16, 18 BSVG)

Zeilen der Seite `site/beitraege/meldepflichten/BSVG-1.md`, gebunden an `BSVG.Meldung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anmeldung binnen einem Monat, Erwerb während der Pension binnen sieben Tagen (§§ 16, 18 BSVG) | `bsvg_anmeldung_zeile`, `bsvg_erwerb_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.BSVG1

/-- § 16 Abs 1: Die Betriebsführer melden sich und ihre Angehörigen binnen einem Monat an. -/
theorem bsvg_anmeldung_zeile :
    AustrianLawLean.BSVG.Meldung.anmeldeFrist true false = some (.monate 1) ∧
    AustrianLawLean.BSVG.Meldung.meldepflichtiger .angehoerige = some .betriebsfuehrer := by decide

/-- § 18 Abs 1 Satz 2: Pensionsbezieher ohne Waisen melden den Erwerb binnen sieben Tagen; Waisen binnen zwei Wochen nach Satz 1. -/
theorem bsvg_erwerb_zeile :
    AustrianLawLean.BSVG.Meldung.anzeigeFrist true true true .erwerb = some (.tage 7) ∧
    AustrianLawLean.BSVG.Meldung.anzeigeFrist true false true .erwerb = some (.wochen 2) := by decide

end AustrianLawLean.Meldepflichten.BSVG1
