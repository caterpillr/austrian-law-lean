import AustrianLawLean.VbgSFG.Fristen

/-!
# Übersicht „Meldepflichten“: Stiftungen in Vorarlberg

Zeilen der Seite `site/beitraege/meldepflichten/VbgSFG.md`, gebunden an die Fachmodule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Stiftungen in Vorarlberg (§§ 9, 11) | `vbg_stiftung_organwechsel`, `vbg_stiftung_unterlagen`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.VbgSFG

/-- § 9 Abs 4: Organwechsel innerhalb von zwei Wochen. -/
theorem vbg_stiftung_organwechsel :
    AustrianLawLean.VbgSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.VbgSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- § 11 Abs 2: Jahresunterlagen bis 30. Juni des Folgejahres. -/
theorem vbg_stiftung_unterlagen :
    AustrianLawLean.VbgSFG.Fristen.abschlussRechtzeitig 2026 ⟨2027, 6, 30⟩ = .ja ∧
    AustrianLawLean.VbgSFG.Fristen.abschlussRechtzeitig 2026 ⟨2027, 7, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.VbgSFG
