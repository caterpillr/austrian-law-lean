import AustrianLawLean.KrntSeveso.Pflichten

/-!
# Meldepflichten: Seveso-Betrieb in Kärnten

Die Zeile dieses Gesetzes auf der Seite Meldepflichten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Mitteilung eines Seveso-Betriebes in Kärnten (§ 4 Abs 2 Z 2) | `ktn_seveso_mitteilung`

namespace AustrianLawLean.Meldepflichten.KrntSeveso

/-- § 4 Abs 2 Z 2 K-SBG 2015: Für die Mitteilung gilt ein Jahr. -/
theorem ktn_seveso_mitteilung :
    AustrianLawLean.KrntSeveso.Pflichten.fristGewahrt (AustrianLawLean.KrntSeveso.Pflichten.fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 1⟩ = .ja ∧
    AustrianLawLean.KrntSeveso.Pflichten.fristGewahrt (AustrianLawLean.KrntSeveso.Pflichten.fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein := by decide

end AustrianLawLean.Meldepflichten.KrntSeveso
