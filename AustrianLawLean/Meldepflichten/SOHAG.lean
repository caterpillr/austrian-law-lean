import AustrianLawLean.SOHAG.Rueckerstattung

/-!
# Änderungsmeldung bei der Sozialhilfe in Oberösterreich für die Übersicht (§ 28 Abs 1 Oö. SOHAG)

Änderungen sind unverzüglich, längstens binnen zwei Wochen anzuzeigen (§ 28 Abs 1): nach Eintritt am 2. März 2026 ist der 17. März zu spät.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen bei der Sozialhilfe in Oberösterreich (§ 28 Abs 1 Oö. SOHAG) | `sohag_meldung_aenderung`

namespace AustrianLawLean.Meldepflichten.SOHAG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Änderungen sind unverzüglich, längstens binnen zwei Wochen anzuzeigen (§ 28 Abs 1): nach Eintritt am 2. März 2026 ist der 17. März zu spät. -/
theorem sohag_meldung_aenderung :
    AustrianLawLean.SOHAG.Rueckerstattung.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = nein := by decide +kernel

end AustrianLawLean.Meldepflichten.SOHAG
