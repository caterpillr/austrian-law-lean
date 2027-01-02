import AustrianLawLean.TAeKG.Mitgliedschaft

/-!
# Übersicht „Meldepflichten“: Änderungen an die Tierärztekammer (§ 10 Abs 4 TÄKG)

Zeilen der Seite `site/beitraege/meldepflichten/TAeKG.md`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen an die Tierärztekammer binnen einer Woche (§ 10 Abs 4 TÄKG) | `taekg_meldung_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TAeKG

/-- § 10 Abs 4: Änderung am 1. März 2027: eine Meldung am 8. März ist rechtzeitig, am 9. März nicht. -/
theorem taekg_meldung_zeile :
    AustrianLawLean.TAeKG.Mitgliedschaft.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧
    AustrianLawLean.TAeKG.Mitgliedschaft.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.TAeKG
