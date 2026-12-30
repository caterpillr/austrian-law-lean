import AustrianLawLean.OoeLuftEG.Bewilligung

/-!
# Anzeige einer Heizung in Oberösterreich für die Übersicht (§ 21 Abs 1 Oö. LuftEG 2002)

Feuerungsanlagen für feste und flüssige Brennstoffe ab 50 kW sind vor der Ausführung anzuzeigen (§ 21 Abs 1 Z 1).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige einer größeren Heizung in Oberösterreich (§ 21 Abs 1 Oö. LuftEG 2002) | `ooelufteg_anzeige_heizung`

namespace AustrianLawLean.Meldepflichten.OoeLuftEG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Feuerungsanlagen für feste und flüssige Brennstoffe ab 50 kW sind vor der Ausführung anzuzeigen (§ 21 Abs 1 Z 1). -/
theorem ooelufteg_anzeige_heizung :
    AustrianLawLean.OoeLuftEG.Bewilligung.anzeigepflichtig ⟨2027, 1, 12⟩ (.festOderFluessig 50000 0) = some true ∧ AustrianLawLean.OoeLuftEG.Bewilligung.anzeigepflichtig ⟨2027, 1, 12⟩ (.festOderFluessig 49999 0) = some false := by decide

end AustrianLawLean.Meldepflichten.OoeLuftEG
