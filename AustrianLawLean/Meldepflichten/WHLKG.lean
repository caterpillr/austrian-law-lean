import AustrianLawLean.WHLKG.Betreiber
import AustrianLawLean.WHLKG.Effizienz

/-!
# Meldepflicht aus dem Wiener Heizungsgesetz für die Übersicht (§ 14a Abs 3, § 12 Abs 5 WHLKG 2015)

Die Zeilen der Seite „Meldepflichten“ zur Anzeige beim Heizungstausch und zur Stilllegung einer mittelgroßen Feuerungsanlage.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige beim Heizungstausch in Wien (§ 14a Abs 3 WHLKG 2015), Stilllegung einer mittelgroßen Anlage (§ 12 Abs 5) | `whlkg_anzeige_vor_inbetriebnahme`, `whlkg_stilllegung_ein_monat`

namespace AustrianLawLean.Meldepflichten.WHLKG

/-- Die Anzeige vor der Inbetriebnahme (§ 14a Abs 3 WHLKG 2015): am Vortag rechtzeitig, danach zu spät. -/
theorem whlkg_anzeige_vor_inbetriebnahme :
    AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ = some .nein := by decide

/-- Die Meldung der Stilllegung (§ 12 Abs 5 WHLKG 2015) binnen eines Monats. -/
theorem whlkg_stilllegung_ein_monat :
    AustrianLawLean.WHLKG.Betreiber.stilllegungsMeldung ⟨2027, 3, 15⟩ ⟨2027, 4, 15⟩ = some .ja ∧
    AustrianLawLean.WHLKG.Betreiber.stilllegungsMeldung ⟨2027, 3, 15⟩ ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.WHLKG
