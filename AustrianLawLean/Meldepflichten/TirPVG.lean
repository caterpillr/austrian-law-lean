import AustrianLawLean.TirPVG.Vermietung

/-!
# Anzeige der Privatzimmervermietung in Tirol für die Übersicht (§ 4 Abs 1 und 4)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Tirol, Privatzimmervermietung dem Bürgermeister anzeigen (§ 4) | `tir_privatzimmer_anzeigen`

namespace AustrianLawLean.Meldepflichten.TirPVG

open AustrianLawLean

/-- Anzuzeigen ist erstmals und bei wesentlicher Änderung. -/
theorem tir_privatzimmer_anzeigen :
    TirPVG.Vermietung.anzeigePflicht .ja true false = .ja ∧ TirPVG.Vermietung.anzeigePflicht .ja false true = .ja ∧
    TirPVG.Vermietung.anzeigePflicht .ja false false = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.TirPVG
