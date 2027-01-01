import AustrianLawLean.BSVG.PvAusgleichszulageVerfahren

/-!
# Übersicht „Meldepflichten“: Änderungen bei der Ausgleichszulage (§ 146 BSVG)

Zeile der Seite `site/beitraege/meldepflichten/BSVG-7.md`, gebunden an `BSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen bei der BSVG-Ausgleichszulage (§§ 146, 18 BSVG) | `bsvg7_ausgleichszulage_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.BSVG7

/-- § 146 Abs 1 mit § 18: zwei Wochen, für Erwerbseinkommen außer bei Waisenpension sieben Tage. -/
theorem bsvg7_ausgleichszulage_zeile :
    AustrianLawLean.BSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true false = some (.wochen 2) ∧
    AustrianLawLean.BSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true true = some (.tage 7) := by decide

end AustrianLawLean.Meldepflichten.BSVG7
