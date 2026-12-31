import AustrianLawLean.GSVG.PvAusgleichszulageVerfahren

/-!
# Übersicht „Meldepflichten“: Änderungen bei der Ausgleichszulage (§ 155 GSVG)

Zeile der Seite `site/beitraege/meldepflichten/GSVG-7.md`, gebunden an `GSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen bei der GSVG-Ausgleichszulage (§§ 155, 20 GSVG) | `gsvg7_ausgleichszulage_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.GSVG7

/-- § 155 Abs 1 mit § 20: zwei Wochen, für Erwerbseinkommen außer bei Waisenpension sieben Tage. -/
theorem gsvg7_ausgleichszulage_zeile :
    AustrianLawLean.GSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true false = some (.wochen 2) ∧
    AustrianLawLean.GSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true true = some (.tage 7) := by decide

end AustrianLawLean.Meldepflichten.GSVG7
