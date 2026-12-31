import AustrianLawLean.OoeBQAG.Dienstleistung

/-!
# Anzeige einer vorübergehenden Dienstleistung in Oberösterreich für die Übersicht (§ 14 Oö. BQAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Dienstleistung in Oberösterreich anzeigen und jährlich erneuern (§ 14 Oö. BQAG) | `ooebqag_anzeige_jaehrlich`

namespace AustrianLawLean.Meldepflichten.OoeBQAG

open AustrianLawLean.OoeBQAG

/-- Ohne Anzeige steht die Erbringung nicht offen. -/
theorem ooebqag_ohne_anzeige_nie :
    dienstleistungNachAnzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ false false .offen .offen .keinBescheid = some .nein := by decide +kernel

/-- Ab dem ersten Jahrestag gilt die Anzeige ohne Erneuerung nicht mehr als aktuell. -/
theorem ooebqag_anzeige_jaehrlich :
    anzeigeAktuell ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 3⟩ = true ∧
    anzeigeAktuell ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = false := by decide +kernel

end AustrianLawLean.Meldepflichten.OoeBQAG
