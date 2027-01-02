import AustrianLawLean.GehG.Bezuege

/-!
# Meldepflichten der Beamtinnen und Beamten des Bundes für die Übersicht (§ 4 Abs 5 GehG)

Die Zeile der Seite „Meldepflichten“: Tatsachen für den Kinderzuschuss (§ 4 Abs 5 und 6 GehG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Kinderzuschuss der Beamtinnen und Beamten (§ 4 Abs 5 GehG) | `gehg_uebersicht_kinderzuschuss`

namespace AustrianLawLean.Meldepflichten.GEHG1

/-- § 4 Abs 5 und 6 GehG: Rechtzeitig gemeldet (binnen einem Monat) gibt es den Zuschuss ab dem Monat der Geburt, später erst ab dem folgenden
    Monatsersten. -/
theorem gehg_uebersicht_kinderzuschuss :
    AustrianLawLean.GehG.Bezuege.kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 20⟩ = ⟨2027, 3, 1⟩ ∧
    AustrianLawLean.GehG.Bezuege.kinderzuschussBeginn ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 21⟩ = ⟨2027, 5, 1⟩ := by
  decide

end AustrianLawLean.Meldepflichten.GEHG1
