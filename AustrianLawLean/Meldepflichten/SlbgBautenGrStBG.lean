import AustrianLawLean.SlbgBautenGrStBG.Befreiung

/-!
# Anzeige der Änderung der Zweckbestimmung für die Übersicht (§ 5 Abs 2 Sbg. BauGStBefG 1998)

Zeile der Seite „Meldepflichten“. Die Grenze stammt aus `SlbgBautenGrStBG.zweckAenderungAnzeige`. Abgerufen am 31. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderung der Zweckbestimmung bei Salzburger Grundsteuerbefreiung | `sbg_zweckaenderung_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SlbgBautenGrStBG

/-- Änderung am 1. März 2026: Anzeige am 29. März rechtzeitig, am 31. März nicht. -/
theorem sbg_zweckaenderung_vier_wochen :
    AustrianLawLean.SlbgBautenGrStBG.zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = .ja ∧
    AustrianLawLean.SlbgBautenGrStBG.zweckAenderungAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.SlbgBautenGrStBG
