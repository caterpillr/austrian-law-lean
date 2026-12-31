import AustrianLawLean.KBQAG.Dienstleistung

/-!
# Anzeige einer vorübergehenden Dienstleistung in Kärnten für die Übersicht (§ 15 K-BQAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Dienstleistung in Kärnten anzeigen und jährlich erneuern (§ 15 K-BQAG) | `kbqag_anzeige_jaehrlich`

namespace AustrianLawLean.Meldepflichten.KBQAG

open AustrianLawLean.KBQAG

/-- Ohne Anzeige steht die Erbringung nicht offen. -/
theorem kbqag_ohne_anzeige_nie :
    dienstleistungNachAnzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ false .offen .offen .keineEntscheidung = some .nein := by decide +kernel

/-- Ab dem ersten Jahrestag gilt die Anzeige ohne Erneuerung nicht mehr als aktuell. -/
theorem kbqag_anzeige_jaehrlich :
    anzeigeAktuell ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 3⟩ = true ∧
    anzeigeAktuell ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = false := by decide +kernel

end AustrianLawLean.Meldepflichten.KBQAG
