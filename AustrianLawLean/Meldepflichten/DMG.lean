import AustrianLawLean.DuengMG.Zulassung

/-!
# Meldepflichten aus dem Düngemittelgesetz 2021 für die Übersicht (§§ 16, 19 DMG 2021)

Die Zeile der Seite „Meldepflichten“ zur Anzeige vor dem geschäftlichen Inverkehrbringen von Düngeprodukten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Anzeige vor dem geschäftlichen Inverkehrbringen von Düngeprodukten (§ 16 DMG 2021) | `dmg_meldung_vor_aufnahme`

namespace AustrianLawLean.Meldepflichten.DMG

open AustrianLawLean.DuengMG.Zulassung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 16 und § 19 Abs 1 Z 2 DMG 2021: Die Meldung am Tag davor ist rechtzeitig, ohne Meldung droht die Strafe bis 4 000 €,
    ohne geschäftlichen Verkehr oder bei einer Ausnahme des § 1 Abs 5 nicht. -/
theorem dmg_meldung_vor_aufnahme :
    meldungStrafbar true false ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) = nein ∧
    meldungStrafbar true false ⟨2027, 3, 2⟩ none = ja ∧
    meldungStrafbar false false ⟨2027, 3, 2⟩ none = nein ∧
    meldungStrafbar true true ⟨2027, 3, 2⟩ none = nein ∧
    StrafZiffer.z2.hoechstbetrag = 4000 := by decide

end AustrianLawLean.Meldepflichten.DMG
