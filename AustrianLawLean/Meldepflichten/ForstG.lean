import AustrianLawLean.ForstG.Faellung
import AustrianLawLean.ForstG.Deckungsschutz

/-!
# Übersicht „Meldepflichten“: Fällungen

Zeilen der Seite `site/beitraege/meldepflichten/ForstG.md`, gebunden an die Fachmodule.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Fällungen im Wald (§§ 14, 86 ForstG) | `forstg_raeumung_eine_woche`, `forstg_nachbarwald_sechs_monate`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.ForstG

/-- § 86 Abs 2: Räumung ab einem halben Hektar, Meldung spätestens eine Woche vorher. -/
theorem forstg_raeumung_eine_woche :
    AustrianLawLean.ForstG.Faellung.meldepflichtig .raeumung 5000 = true ∧
    AustrianLawLean.ForstG.Faellung.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = .ja ∧
    AustrianLawLean.ForstG.Faellung.meldungRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 3, 10⟩ = .nein := by decide +kernel

/-- § 14 Abs 5 lit a: Anzeige sechs Monate vor der Fällung neben altem Nachbarwald. -/
theorem forstg_nachbarwald_sechs_monate :
    AustrianLawLean.ForstG.Deckungsschutz.anzeigeRechtzeitig ⟨2027, 10, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.ForstG.Deckungsschutz.anzeigeRechtzeitig ⟨2027, 10, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.ForstG
