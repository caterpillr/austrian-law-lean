import AustrianLawLean.BDG.Disziplinar

/-!
# Meldepflichten suspendierter Bundesbeamter für die Übersicht (§ 112 Abs 5 BDG)

Die Zeile der Seite „Meldepflichten“: Einkünfte aus einer erwerbsmäßigen oder unzulässigen Nebenbeschäftigung während der Suspendierung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Nebeneinkünfte während der Suspendierung (§ 112 Abs 5 BDG) | `bdg_uebersicht_suspendierung_nebeneinkuenfte`

namespace AustrianLawLean.Meldepflichten.BDG4

/-- § 112 Abs 5: Ohne Bekanntgabe gilt der Monatsbezug als Einkommen; bekannt gegebene Einkünfte über ein Drittel erhöhen die Kürzung. -/
theorem bdg_uebersicht_suspendierung_nebeneinkuenfte :
    AustrianLawLean.BDG.Disziplinar.auszahlung 300000 .verfuegt true none = 0 ∧
    AustrianLawLean.BDG.Disziplinar.auszahlung 300000 .verfuegt true (some 150000) = 150000 := by decide

end AustrianLawLean.Meldepflichten.BDG4
