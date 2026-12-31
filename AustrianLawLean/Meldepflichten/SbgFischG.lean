import AustrianLawLean.SbgFischG.Pacht
import AustrianLawLean.SbgFischG.Bewirtschaftung

/-!
# Meldepflichten aus dem Salzburger Fischereigesetz ab 2027 für die Übersicht (§§ 8, 14)

Die Zeilen der Seite „Meldepflichten“ zur Bewirtschafterbestellung und zu Eingriffen in ein Fischwasser.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Salzburger Fischereigesetz ab 2027 (§ 8 Abs 3, § 14 Abs 1) | `sbgfischg_bestellung_anzeige`, `sbgfischg_eingriff_verstaendigung`

namespace AustrianLawLean.Meldepflichten.SbgFischG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 8 Abs 3: Bestellung am 2. März 2027; am 30. März ist die Anzeige rechtzeitig, am 31. März nicht. -/
theorem sbgfischg_bestellung_anzeige :
    AustrianLawLean.SbgFischG.Pacht.anzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = some ja ∧
    AustrianLawLean.SbgFischG.Pacht.anzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = some nein := by decide +kernel

/-- § 14 Abs 1: drei Wochen vorher und schriftlich und nachweislich; ohne Schriftform genügt es nicht. -/
theorem sbgfischg_eingriff_verstaendigung :
    AustrianLawLean.SbgFischG.Bewirtschaftung.verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja true true = some ja ∧
    AustrianLawLean.SbgFischG.Bewirtschaftung.verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja false true = some nein := by decide +kernel

end AustrianLawLean.Meldepflichten.SbgFischG
