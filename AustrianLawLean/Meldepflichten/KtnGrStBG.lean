import AustrianLawLean.KtnGrStBG.Befreiung

/-!
# Bekanntgabe der Änderung der Zweckbestimmung in Kärnten (§ 4 Abs 2 K-GSBG)

Zeile der Seite „Meldepflichten“. Die Grenze stammt aus `KtnGrStBG.meldungRechtzeitig`. Abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderung der Zweckbestimmung bei der Kärntner Grundsteuerbefreiung | `ktngrstbg_bekanntgabe_ein_monat`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnGrStBG

/-- Änderung am 1. März 2027: Bekanntgabe am 1. April rechtzeitig, am 2. April nicht. -/
theorem ktngrstbg_bekanntgabe_ein_monat :
    AustrianLawLean.KtnGrStBG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    AustrianLawLean.KtnGrStBG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KtnGrStBG
