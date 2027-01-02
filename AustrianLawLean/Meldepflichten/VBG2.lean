import AustrianLawLean.VBG.Bezuege

/-!
# Meldepflichten der Vertragsbediensteten des Bundes für die Übersicht (§ 16 VBG)

Die Zeile der Seite „Meldepflichten“: Tatsachen für den Kinderzuschuss (§ 16 VBG mit § 4 Abs 5 und 6 GehG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Kinderzuschuss (§ 16 VBG, § 4 Abs 5 GehG) | `vbg_uebersicht_kinderzuschuss`

namespace AustrianLawLean.Meldepflichten.VBG2

/-- § 16 VBG mit § 4 Abs 5 und 6 GehG: Rechtzeitig gemeldet (binnen einem Monat) gibt es den Zuschuss ab dem Monat der
    Geburt, später erst ab dem folgenden Monatsersten. -/
theorem vbg_uebersicht_kinderzuschuss :
    AustrianLawLean.VBG.Bezuege.kinderzuschussAb ⟨2027, 1, 11⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 20⟩ = ⟨2027, 3, 1⟩ ∧
    AustrianLawLean.VBG.Bezuege.kinderzuschussAb ⟨2027, 1, 11⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 21⟩ = ⟨2027, 5, 1⟩ := by
  decide

end AustrianLawLean.Meldepflichten.VBG2
