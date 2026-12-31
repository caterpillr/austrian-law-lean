import AustrianLawLean.Meldepflichten.Uebersicht
import AustrianLawLean.TirKJHEV.Voraussetzungen

/-!
# Mitteilungen privater Kinder- und Jugendhilfeeinrichtungen in Tirol (§ 12 Tir. KJHEV)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Tirol, Einstellung einer Kinder- und Jugendhilfeeinrichtung sechs Monate vorher (§ 12 Tir. KJHEV) | `tir_kjh_einstellung_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TirKJHEV

/-- Anzeige am 31. Jänner 2026, Einstellung am 31. Juli 2026: keine Weiterbetriebspflicht mehr; einen Tag früher schon (§ 12 Abs 2). -/
theorem tir_kjh_einstellung_sechs_monate :
    AustrianLawLean.TirKJHEV.weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩ .nein = .nein ∧
    AustrianLawLean.TirKJHEV.weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ .nein = .ja := by decide +kernel

end AustrianLawLean.Meldepflichten.TirKJHEV
