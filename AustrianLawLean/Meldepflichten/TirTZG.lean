import AustrianLawLean.TirTZG.Besamung

/-!
# Übersicht „Meldepflichten“: Besamung in Tirol (Tir. TZG 2019)

Zeilen der Seite `site/beitraege/meldepflichten/TirTZG.md`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Besamung in Tirol (Tir. TZG 2019) | `tirtzg_anzeige_zeile`, `tirtzg_erbfehler_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TirTZG

/-- § 12 Abs 4: Ohne Anzeige steht die Bestimmung der Tätigkeit entgegen, mit Anzeige nicht; Tierärzte brauchen sie nicht. -/
theorem tirtzg_anzeige_zeile :
    AustrianLawLean.TirTZG.Besamung.taetigkeit
      { AustrianLawLean.TirTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig ∧
    AustrianLawLean.TirTZG.Besamung.taetigkeit AustrianLawLean.TirTZG.Besamung.beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis ∧
    AustrianLawLean.TirTZG.Besamung.besamen .tierarzt
      { AustrianLawLean.TirTZG.Besamung.beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis := by
  decide +kernel

/-- § 9 Abs 1: Tierhalter und Besamer müssen ein wichtiges Vorkommnis berichten. -/
theorem tirtzg_erbfehler_zeile :
    AustrianLawLean.TirTZG.Besamung.berichtPflicht true true ⟨2026, 3, 1⟩ = some true ∧
    AustrianLawLean.TirTZG.Besamung.berichtPflicht false true ⟨2026, 3, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.Meldepflichten.TirTZG
