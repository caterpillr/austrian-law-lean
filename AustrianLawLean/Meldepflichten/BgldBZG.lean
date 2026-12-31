import AustrianLawLean.BgldBZG.Wanderung

/-!
# Wandern mit Bienen im Burgenland anmelden (§ 11 Abs 1 Bgld. Bienenzuchtgesetz)

Eine Zeile der Seite „Meldepflichten“: schriftlich, vor der Zuwanderung. Die Frist in Tagen nennt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wandern mit Bienen im Burgenland anmelden (§ 11 Abs 1 Bgld. Bienenzuchtgesetz) | `bgld_bzg_wanderung_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.BgldBZG

/-- § 11 Abs 2: Ohne Zustimmung darf die Zuwanderung untersagt werden. -/
theorem bgld_bzg_wanderung_melden :
    AustrianLawLean.BgldBZG.Wanderung.untersagbar { AustrianLawLean.BgldBZG.Wanderung.musterAnmeldung with zustimmung := false } = some true := by decide +kernel

end AustrianLawLean.Meldepflichten.BgldBZG
