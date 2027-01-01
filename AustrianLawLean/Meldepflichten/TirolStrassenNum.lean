import AustrianLawLean.TirolStrassenNum.Nummerierung

/-!
# Übersicht „Meldepflichten“: Wohnungsbezeichnung in Tirol

Zeilen der Seite `site/beitraege/meldepflichten/TirolStrassenNum.md`, gebunden an das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Mitteilung der Wohnungsbezeichnung an die Gemeinde (Tirol, § 4 Abs 8) | `tirol_wohnungsbezeichnung_ein_monat`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.TirolStrassenNum

/-- § 4 Abs 8 Satz 1: ein Monat ab der Kenntlichmachung, hier ohne freien Tag am Ende. -/
theorem tirol_wohnungsbezeichnung_ein_monat :
    AustrianLawLean.TirolStrassenNum.Nummerierung.mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    AustrianLawLean.TirolStrassenNum.Nummerierung.mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.TirolStrassenNum
