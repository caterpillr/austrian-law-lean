import AustrianLawLean.WHLKG.Effizienz

/-!
# Meldepflicht aus dem Wiener Heizungsgesetz für die Übersicht (§ 14a Abs 3 WHLKG 2015)

Die Zeile der Seite „Meldepflichten“ zur Anzeige beim Heizungstausch.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige beim Heizungstausch in Wien (§ 14a Abs 3 WHLKG 2015) | `whlkg_anzeige_vor_inbetriebnahme`

namespace AustrianLawLean.Meldepflichten.WHLKG

/-- Die Anzeige vor der Inbetriebnahme (§ 14a Abs 3 WHLKG 2015): am Vortag rechtzeitig, danach zu spät. -/
theorem whlkg_anzeige_vor_inbetriebnahme :
    AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ = some .nein := by decide

end AustrianLawLean.Meldepflichten.WHLKG
