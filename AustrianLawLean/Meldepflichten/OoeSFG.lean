import AustrianLawLean.OoeSFG.Fristen

/-!
# Übersicht „Meldepflichten“: Stiftungen in Oberösterreich

Zeilen der Seite `site/beitraege/meldepflichten/OoeSFG.md`, gebunden an die Fachmodule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Organwechsel bei Stiftungen in Oberösterreich (§ 10 Abs 4) | `ooe_stiftung_organwechsel`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.OoeSFG

/-- § 10 Abs 4 Oö. StiftFG: Organwechsel binnen zwei Wochen. -/
theorem ooe_stiftung_organwechsel :
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.OoeSFG
