import AustrianLawLean.AerzteG.Ausbildungsverfahren

/-!
# Meldung der ärztlichen Ausbildung durch Lehrpraxen für die Übersicht

Die Zeile der Seite „Meldepflichten“ zu § 13a Abs 3 Ärztegesetz 1998 (`NOR40260689`). Abgerufen am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Meldung der Ausbildung binnen einem Monat (§ 13a Abs 3 ÄrzteG) | `aerzte_meldung_ausbildung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.AerzteG

open AustrianLawLean.AerzteG.Ausbildungsverfahren

/-- Beginn am 10. März 2027: Am 9. April ist die Meldung rechtzeitig, am 10. Mai nicht mehr. -/
theorem aerzte_meldung_ausbildung :
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.AerzteG
