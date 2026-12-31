import AustrianLawLean.HEG.Ueberleitung

/-!
# Übersicht „Meldepflichten“: neue Krankenversicherung nach dem HEG

Zeile der Seite `site/beitraege/meldepflichten/HEG.md`, gebunden an `HEG.Ueberleitung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Heeresentschädigung (§ 29 HEG) | `heg_kv_meldung_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.HEG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 29 Satz 2: Wer eine Zuteilung hatte und jetzt gesetzlich versichert ist, hat zu melden; ohne gesetzliche Versicherung nicht. -/
theorem heg_kv_meldung_zeile :
    AustrianLawLean.HEG.Ueberleitung.kvMeldepflicht ⟨2027, 1, 1⟩ true true = some ja ∧
    AustrianLawLean.HEG.Ueberleitung.kvMeldepflicht ⟨2027, 1, 1⟩ true false = some nein := by decide

end AustrianLawLean.Meldepflichten.HEG
