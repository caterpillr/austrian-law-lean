import AustrianLawLean.WHLKG.Effizienz

/-!
# Anzeige beim Tausch des Wärmeerzeugers in Wien für die Übersicht (§ 14a Abs 3 WHLKG 2015)

Die Anzeige ist vor der Inbetriebnahme des neuen Erzeugers zu erstatten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Wien, Anzeige vor Inbetriebnahme des neuen Wärme- oder Kälteerzeugers (§ 14a Abs 3 WHLKG 2015) | `whlkg_anzeige_erzeugertausch`

namespace AustrianLawLean.Meldepflichten.WHLKG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 14a Abs 3: Am Tag vor der Inbetriebnahme ist die Anzeige rechtzeitig, am Tag danach nicht mehr. -/
theorem whlkg_anzeige_erzeugertausch :
    AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 1, 11⟩ = some ja ∧ AustrianLawLean.WHLKG.Effizienz.anzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 1, 13⟩ = some nein := by decide

end AustrianLawLean.Meldepflichten.WHLKG
