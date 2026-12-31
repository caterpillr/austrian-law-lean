import AustrianLawLean.OoeBZG.Wanderung

/-!
# Wanderbienenstand in Oberösterreich anzeigen (§ 10 Oö. Bienenzuchtgesetz)

Eine Zeile der Seite „Meldepflichten“: mindestens acht Tage vor der Zuwanderung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wanderbienenstand in Oberösterreich anzeigen (§ 10 Oö. Bienenzuchtgesetz) | `ooe_bzg_wanderung_anzeigen`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.OoeBZG

/-- § 10 Abs 1: acht Tage vor der Zuwanderung genügen, sieben nicht. -/
theorem ooe_bzg_wanderung_anzeigen :
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja ∧
    AustrianLawLean.OoeBZG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 4⟩ ⟨2027, 5, 11⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.OoeBZG
