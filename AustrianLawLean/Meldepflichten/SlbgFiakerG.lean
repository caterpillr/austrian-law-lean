import AustrianLawLean.SlbgFiakerG.Unternehmen

/-!
# Anzeige einer vorübergehenden Fiakerfahrt in Salzburg (§ 3 Abs 2 Salzburger Fiakergesetz)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: vorübergehende Fiakertätigkeit aus einem anderen Bundesland anzeigen (§ 3 Abs 2 Fiakergesetz) | `fiaker_anzeige_vorher`

namespace AustrianLawLean.Meldepflichten.SlbgFiakerG

/-- Die Anzeige ist spätestens eine Woche vor Beginn fällig. -/
theorem fiaker_anzeige_vorher :
    AustrianLawLean.SlbgFiakerG.Unternehmen.anzeigeRechtzeitig ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = .ja ∧
    AustrianLawLean.SlbgFiakerG.Unternehmen.anzeigeRechtzeitig ⟨2026, 6, 9⟩ ⟨2026, 6, 15⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.SlbgFiakerG
