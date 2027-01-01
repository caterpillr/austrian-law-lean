import AustrianLawLean.VbgPflegeheimG.Anzeige

/-!
# Meldepflichten: Pflegeheim in Vorarlberg

Die Zeile dieses Gesetzes auf der Seite Meldepflichten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige eines Pflegeheimes in Vorarlberg (§§ 15, 16) | `vbg_pflegeheim_anzeigen`

namespace AustrianLawLean.Meldepflichten.VbgPflegeheimG

/-- §§ 15 und 16 Pflegeheimgesetz: Errichtung, Betriebsaufnahme und Verpachtung sind anzuzeigen. -/
theorem vbg_pflegeheim_anzeigen :
    AustrianLawLean.VbgPflegeheimG.Anzeige.pflichtZu15 .errichtung = .ja ∧
    AustrianLawLean.VbgPflegeheimG.Anzeige.pflichtZu16 .betriebsaufnahme = .ja ∧
    AustrianLawLean.VbgPflegeheimG.Anzeige.pflichtZu16 .verpachtung = .ja := by decide

end AustrianLawLean.Meldepflichten.VbgPflegeheimG
