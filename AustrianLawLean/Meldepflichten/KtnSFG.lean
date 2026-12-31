import AustrianLawLean.KtnSFG.Fristen

/-!
# Übersicht „Meldepflichten“: Stiftungen in Kärnten

Zeile der Seite `site/beitraege/meldepflichten/KtnSFG.md`, gebunden an das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Organwechsel bei Stiftungen in Kärnten (§ 10 Abs 4) | `ktn_stiftung_organwechsel`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnSFG

/-- § 10 Abs 4 K-SFG: Organwechsel binnen zwei Wochen. -/
theorem ktn_stiftung_organwechsel :
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KtnSFG
