import AustrianLawLean.BDG.Karenzurlaub
import AustrianLawLean.BDG.Freistellung

/-!
# Meldepflichten der Bundesbeamten für die Übersicht (§§ 75c, 78d BDG)

Die Zeilen der Seite „Meldepflichten“: Wegfall der Voraussetzungen der Pflegekarenz und der Maßnahme zur Sterbebegleitung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wegfall bei Pflegekarenz (§ 75c Abs 4) und Hospiz (§ 78d Abs 5) | `bdg_meldung_pflegekarenz_wegfall`, `bdg_meldung_hospiz_wegfall`

namespace AustrianLawLean.Meldepflichten.BDG3

/-- § 75c Abs 4: Meldung binnen zwei Wochen. -/
theorem bdg_meldung_pflegekarenz_wegfall :
    AustrianLawLean.BDG.Karenzurlaub.wegfallMeldefrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    AustrianLawLean.BDG.Karenzurlaub.wegfallMeldefrist ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- § 78d Abs 5: Meldung binnen zwei Wochen. -/
theorem bdg_meldung_hospiz_wegfall :
    AustrianLawLean.BDG.Freistellung.wegfallMeldefrist78d ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    AustrianLawLean.BDG.Freistellung.wegfallMeldefrist78d ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Meldepflichten.BDG3
