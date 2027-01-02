import AustrianLawLean.VBG.Ausbildungskosten

/-!
# Meldepflichten der Vertragsbediensteten des Bundes für die Übersicht (§ 30 Abs 8 VBG)

Die Zeile der Seite „Meldepflichten“: Bekanntgabe der beabsichtigten oder bezogenen Pension beim Ende des Dienstverhältnisses.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Pensionsbekanntgabe beim Ende (§ 30 Abs 8 VBG) | `vbg_uebersicht_pension`

namespace AustrianLawLean.Meldepflichten.VBG4

/-- § 30 Abs 8: Wer die Pension beabsichtigt oder schon bezieht, hat sie bekannt zu geben, sonst nicht. -/
theorem vbg_uebersicht_pension :
    AustrianLawLean.VBG.Ausbildungskosten.pensionsmeldungPflicht false true = true ∧
    AustrianLawLean.VBG.Ausbildungskosten.pensionsmeldungPflicht true false = true ∧
    AustrianLawLean.VBG.Ausbildungskosten.pensionsmeldungPflicht false false = false := by decide

end AustrianLawLean.Meldepflichten.VBG4
