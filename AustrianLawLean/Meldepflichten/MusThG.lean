import AustrianLawLean.MusThG.Pflichten
import AustrianLawLean.MusThG.Verschwiegenheit

/-!
# Übersicht „Meldepflichten“: Musiktherapie (§§ 24 Abs 1 und 32 Abs 4 MusThG)

Zeilen der Seite `site/beitraege/meldepflichten/MusThG.md`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Musiktherapie (§§ 24, 32 MusThG) | `musth_aenderung_zeile`, `musth_anzeige_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.MusThG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 24 Abs 1: eine Namensänderung am 10. März 2027 ist am 9. April 2027 rechtzeitig gemeldet. -/
theorem musth_aenderung_zeile :
    AustrianLawLean.MusThG.Pflichten.meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ ⟨2027, 4, 9⟩ = some ja ∧
    AustrianLawLean.MusThG.Pflichten.meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ ⟨2027, 4, 13⟩ = some nein := by decide +kernel

/-- § 32 Abs 4 und 5: ohne Ausnahme besteht die Anzeigepflicht; gegen den ausdrücklichen Willen ohne Gefahr nicht. -/
theorem musth_anzeige_zeile :
    AustrianLawLean.MusThG.Verschwiegenheit.anzeigepflicht ⟨2027, 1, 1⟩ AustrianLawLean.MusThG.Verschwiegenheit.musterVerdacht
      AustrianLawLean.MusThG.Verschwiegenheit.keineAusnahme = ja ∧
    AustrianLawLean.MusThG.Verschwiegenheit.anzeigepflicht ⟨2027, 1, 1⟩ AustrianLawLean.MusThG.Verschwiegenheit.musterVerdacht
      { AustrianLawLean.MusThG.Verschwiegenheit.keineAusnahme with widersprichtWillen := ja } = nein := by decide

end AustrianLawLean.Meldepflichten.MusThG
