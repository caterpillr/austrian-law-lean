import AustrianLawLean.OoeLuftEG.Bewilligung
import AustrianLawLean.OoeLuftEG.Datenbank

/-!
# Anzeige einer Heizung in Oberösterreich für die Übersicht (§ 21 Abs 1 Oö. LuftEG 2002)

Feuerungsanlagen für feste und flüssige Brennstoffe ab 50 kW sind vor der Ausführung anzuzeigen (§ 21 Abs 1 Z 1). Dazu die
Eintragung der Auflassung binnen vier Wochen ab der Beauftragung (§ 49a Abs 11).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige einer größeren Heizung in Oberösterreich (§ 21 Abs 1 Oö. LuftEG 2002), Eintragung der Auflassung (§ 49a Abs 11) | `ooelufteg_anzeige_heizung`, `ooelufteg_auflassung_eintragung`

namespace AustrianLawLean.Meldepflichten.OoeLuftEG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Feuerungsanlagen für feste und flüssige Brennstoffe ab 50 kW sind vor der Ausführung anzuzeigen (§ 21 Abs 1 Z 1). -/
theorem ooelufteg_anzeige_heizung :
    AustrianLawLean.OoeLuftEG.Bewilligung.anzeigepflichtig ⟨2027, 1, 12⟩ (.festOderFluessig 50000 0) = some true ∧ AustrianLawLean.OoeLuftEG.Bewilligung.anzeigepflichtig ⟨2027, 1, 12⟩ (.festOderFluessig 49999 0) = some false := by decide

/-- Beauftragung am 12. Jänner 2027: die Eintragung der Auflassung ist am 9. Februar rechtzeitig, am 10. Februar nicht. -/
theorem ooelufteg_auflassung_eintragung :
    AustrianLawLean.OoeLuftEG.Datenbank.eintragungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 9⟩ = some .ja ∧ AustrianLawLean.OoeLuftEG.Datenbank.eintragungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 10⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.OoeLuftEG
