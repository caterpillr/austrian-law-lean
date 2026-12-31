import AustrianLawLean.SlbgTZG.Besamung

/-!
# Übersicht „Meldepflichten“: Besamung in Salzburg (Sbg. TZG 2021)

Zeilen der Seite `site/beitraege/meldepflichten/SlbgTZG.md`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Besamung in Salzburg (Sbg. TZG 2021) | `slbgtzg_anzeige_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SlbgTZG

/-- § 15 Abs 4: Ohne Anzeige steht die Bestimmung der Tätigkeit entgegen, mit Anzeige nicht; Tierärzte brauchen sie nicht. -/
theorem slbgtzg_anzeige_zeile :
    AustrianLawLean.SlbgTZG.Besamung.taetigkeit
      { AustrianLawLean.SlbgTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig ∧
    AustrianLawLean.SlbgTZG.Besamung.taetigkeit AustrianLawLean.SlbgTZG.Besamung.beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis ∧
    AustrianLawLean.SlbgTZG.Besamung.besamen .tierarzt
      { AustrianLawLean.SlbgTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis := by
  decide +kernel

end AustrianLawLean.Meldepflichten.SlbgTZG
