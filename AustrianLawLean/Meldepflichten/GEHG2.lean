import AustrianLawLean.GehG.Ausland

/-!
# Meldepflichten im Ausland verwendeter Beamtinnen und Beamten für die Übersicht (§ 21g Abs 12 GehG)

Die Zeile der Seite „Meldepflichten“: Tatsachen zu den Zuschlägen nach § 21a Z 7 und 8 und den Zuschüssen nach §§ 21c bis 21f.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen zu Auslandszuschlägen und -zuschüssen (§ 21g Abs 12 GehG) | `gehg_uebersicht_auslandsmeldung`

namespace AustrianLawLean.Meldepflichten.GEHG2

/-- § 21g Abs 12 GehG: Meldung binnen einem Monat ab der Tatsache, bei nachgewiesener späterer Kenntnis ab dieser. -/
theorem gehg_uebersicht_auslandsmeldung :
    AustrianLawLean.GehG.Ausland.meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ = .ja ∧
    AustrianLawLean.GehG.Ausland.meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 4, 2⟩ = .nein ∧
    AustrianLawLean.GehG.Ausland.meldungRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 10⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Meldepflichten.GEHG2
