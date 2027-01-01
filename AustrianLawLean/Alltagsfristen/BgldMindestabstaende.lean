import AustrianLawLean.BgldMindestabstaende.Pflanzabstand

/-!
# Frist zu den Mindestabständen im Burgenland für die Übersicht (§ 8 Abs 2)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, Auftrag zur Änderung nur bei Kenntnis der Behörde binnen eines Jahres (§ 8 Abs 2) | `bgld_mindestabstand_jahresfrist`

namespace AustrianLawLean.Alltagsfristen.BgldMindestabstaende

open AustrianLawLean

/-- Pflanzung beendet am 1. März 2024: Kenntnis im Februar 2025 reicht, im Juni 2026 nicht mehr. -/
theorem bgld_mindestabstand_jahresfrist :
    BgldMindestabstaende.kenntnisInFrist ⟨2024, 3, 1⟩ ⟨2025, 2, 1⟩ = .ja ∧
    BgldMindestabstaende.kenntnisInFrist ⟨2024, 3, 1⟩ ⟨2026, 6, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldMindestabstaende
