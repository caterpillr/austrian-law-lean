import AustrianLawLean.ASVG.Unfallverfahren363

/-!
# Meldepflicht aus dem ASVG für die Übersicht (§ 363 Abs 2 ASVG)

Die Zeile der Seite „Meldepflichten“ zum ärztlichen Verdacht einer Berufskrankheit.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ärztinnen und Ärzte melden den begründeten Verdacht einer Berufskrankheit (§ 363 Abs 2 ASVG) | `asvg_verdacht_berufskrankheit`

namespace AustrianLawLean.Meldepflichten.ASVG16

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 363 Abs 2 ASVG: Begründeter Verdacht ist binnen fünf Tagen zu melden, die Strafe reicht bis 440 Euro. -/
theorem asvg_verdacht_berufskrankheit :
    AustrianLawLean.ASVG.Unfallverfahren363.meldepflichtig (.aerztlicherVerdacht ja) = ja ∧
    AustrianLawLean.ASVG.Unfallverfahren363.rechtzeitigGemeldet (.aerztlicherVerdacht ja) ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some nein ∧
    AustrianLawLean.ASVG.Unfallverfahren363.arztStrafrahmen true false = some (44000, 14) := by decide +kernel

end AustrianLawLean.Meldepflichten.ASVG16
