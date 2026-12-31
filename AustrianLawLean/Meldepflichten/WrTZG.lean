import AustrianLawLean.WrTZG.Besamung

/-!
# Übersicht „Meldepflichten“: Besamung in Wien (Wr. TZG 2021)

Zeilen der Seite `site/beitraege/meldepflichten/WrTZG.md`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Besamung in Wien (Wr. TZG 2021) | `wrtzg_anzeige_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.WrTZG

/-- § 12 Abs 4: Ohne Anzeige steht die Bestimmung der Tätigkeit entgegen, mit Anzeige nicht; Tierärzte brauchen sie nicht. -/
theorem wrtzg_anzeige_zeile :
    AustrianLawLean.WrTZG.Besamung.taetigkeit
      { AustrianLawLean.WrTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig ∧
    AustrianLawLean.WrTZG.Besamung.taetigkeit AustrianLawLean.WrTZG.Besamung.beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis ∧
    AustrianLawLean.WrTZG.Besamung.besamen .tierarzt
      { AustrianLawLean.WrTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis := by
  decide +kernel

end AustrianLawLean.Meldepflichten.WrTZG
