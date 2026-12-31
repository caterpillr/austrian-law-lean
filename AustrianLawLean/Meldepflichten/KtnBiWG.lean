import AustrianLawLean.KtnBiWG.Wanderung

/-!
# Wanderbienenstand in Kärnten anzeigen (§ 8 Abs 1 Kärntner Bienenwirtschaftsgesetz)

Eine Zeile der Seite „Meldepflichten“: längstens zwei Wochen vor der Aufstellung, außerhalb der Gemeinde des Heimbienenstandes.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wanderbienenstand in Kärnten anzeigen (§ 8 Abs 1 Kärntner Bienenwirtschaftsgesetz) | `ktn_biwg_wanderung_anzeigen`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnBiWG

/-- § 8 Abs 1: zwei Wochen Vorlauf genügen, 13 Tage nicht. -/
theorem ktn_biwg_wanderung_anzeigen :
    AustrianLawLean.KtnBiWG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some .ja ∧
    AustrianLawLean.KtnBiWG.Wanderung.anzeigeRechtzeitig ⟨2027, 5, 4⟩ ⟨2027, 5, 17⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KtnBiWG
