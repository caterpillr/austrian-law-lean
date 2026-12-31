import AustrianLawLean.NOeBZG.Wanderung

/-!
# Meldung eines Wanderbienenstandes für die Übersicht (§ 8 Abs 1 NÖ Bienenzuchtgesetz)

Eine Zeile der Seite „Meldepflichten“: spätestens fünf Tage vor der Zuwanderung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wanderbienenstand in Niederösterreich melden | `noebzg_wanderstand_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.NOeBZG

/-- § 8 Abs 1: fünf Tage vor der Zuwanderung genügen, vier nicht. -/
theorem noebzg_wanderstand_melden :
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 3⟩ ⟨2027, 5, 8⟩ = some .ja ∧
    AustrianLawLean.NOeBZG.Wanderung.meldefristW ⟨2027, 5, 4⟩ ⟨2027, 5, 8⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.NOeBZG
