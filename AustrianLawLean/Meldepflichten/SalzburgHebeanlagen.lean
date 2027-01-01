import AustrianLawLean.SalzburgHebeanlagen.Hebeanlagen

/-!
# Übersicht „Meldepflichten“: Unfall an einer Hebeanlage in Salzburg

Zeilen der Seite `site/beitraege/meldepflichten/SalzburgHebeanlagen.md`, gebunden an das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Unfall an einer Hebeanlage melden (Salzburg, § 8 Abs 1) | `sbg_hebeanlage_unfall_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SalzburgHebeanlagen

/-- § 8 Abs 1 Satz 2: an Behörde und Inspektionsstelle, unverzüglich. -/
theorem sbg_hebeanlage_unfall_melden :
    AustrianLawLean.SalzburgHebeanlagen.unfallGemeldet true true .ja = .ja ∧
    AustrianLawLean.SalzburgHebeanlagen.unfallGemeldet true false .ja = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.SalzburgHebeanlagen
