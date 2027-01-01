import AustrianLawLean.KrntKFSchG.Genehmigung

/-!
# Fristen des Kärntner Kulturflächenschutzgesetzes für die Übersicht (§§ 4 und 7)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Genehmigung vor der Kulturumwandlung und Sperre nach zehn Jahren (§§ 4, 7 K-KFSchG) | `krnt_genehmigung_rechtzeitig`, `krnt_vorschreibung_sperre`

namespace AustrianLawLean.Alltagsfristen.KrntKFSchG

open AustrianLawLean

/-- Naturverjüngung: bei 99 cm rechtzeitig, bei 100 cm nicht mehr. -/
theorem krnt_genehmigung_rechtzeitig :
    KrntKFSchG.rechtzeitig .naturverjuengung .offen 99 = .ja ∧ KrntKFSchG.rechtzeitig .naturverjuengung .offen 100 = .nein ∧
    KrntKFSchG.rechtzeitig .christbaumkultur .nein 0 = .nein := by
  decide +kernel

/-- Aufforstung 2016: am zehnten Jahrestag noch möglich, Ende 2026 gesperrt; Naturverjüngung sperrt die Überschirmung. -/
theorem krnt_vorschreibung_sperre :
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ .nein = .ja ∧
    KrntKFSchG.zulaessigNach7 .aufforstung ⟨2016, 6, 1⟩ ⟨2026, 12, 1⟩ .nein = .nein ∧
    KrntKFSchG.zulaessigNach7 .naturverjuengung ⟨2016, 6, 1⟩ ⟨2020, 1, 1⟩ .ja = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KrntKFSchG
