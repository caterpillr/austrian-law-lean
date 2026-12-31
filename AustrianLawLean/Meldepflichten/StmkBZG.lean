import AustrianLawLean.StmkBZG.Wanderung

/-!
# Wandern mit Bienen in der Steiermark melden (§ 14 Abs 1 Stmk. Bienenzuchtgesetz)

Eine Zeile der Seite „Meldepflichten“: schriftlich, vor der Zuwanderung. Die Frist in Tagen nennt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wandern mit Bienen in der Steiermark melden (§ 14 Abs 1 Stmk. Bienenzuchtgesetz) | `stmk_bzg_wanderung_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.StmkBZG

/-- § 14 Abs 3: Ohne Zustimmung des Grundbesitzers ist die Zuwanderung zu untersagen. -/
theorem stmk_bzg_wanderung_melden :
    AustrianLawLean.StmkBZG.Wanderung.untersagen { AustrianLawLean.StmkBZG.Wanderung.musterMeldung with zustimmung := false } = some true := by decide +kernel

end AustrianLawLean.Meldepflichten.StmkBZG
