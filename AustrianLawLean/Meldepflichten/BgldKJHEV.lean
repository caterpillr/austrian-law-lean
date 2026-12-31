import AustrianLawLean.Meldepflichten.Uebersicht
import AustrianLawLean.BgldKJHEV.Einrichtungen

/-!
# Meldungen von Kinder- und Jugendhilfeeinrichtungen im Burgenland (§ 18 Bgld. KJHEV)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Burgenland, Meldung einer Kinder- und Jugendhilfeeinrichtung binnen drei Tagen (§ 18 Bgld. KJHEV) | `bgld_kjh_meldung_drei_tage`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.BgldKJHEV

/-- Kenntnis am 27. Februar 2027: Der dritte Tag ist der 2. März (§ 18). -/
theorem bgld_kjh_meldung_drei_tage :
    AustrianLawLean.BgldKJHEV.meldefristEnde ⟨2027, 2, 27⟩ = some ⟨2027, 3, 2⟩ := by decide +kernel

end AustrianLawLean.Meldepflichten.BgldKJHEV
