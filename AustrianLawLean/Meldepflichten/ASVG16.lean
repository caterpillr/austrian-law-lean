import AustrianLawLean.ASVG.Unfallverfahren363

/-!
# Meldepflichten aus dem ASVG für die Übersicht (§ 363 Abs 1 und 2 ASVG)

Die Zeilen der Seite „Meldepflichten“ zur Berufskrankheit: ärztlicher Verdacht und Meldung durch den Arbeitgeber.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ärztinnen und Ärzte melden den begründeten Verdacht einer Berufskrankheit (§ 363 Abs 2 ASVG), Arbeitgeber die Berufskrankheit (§ 363 Abs 1 ASVG) | `asvg_verdacht_berufskrankheit`, `asvg_meldung_berufskrankheit`

namespace AustrianLawLean.Meldepflichten.ASVG16

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 363 Abs 2 ASVG: Begründeter Verdacht ist binnen fünf Tagen zu melden, die Strafe reicht bis 440 Euro. -/
theorem asvg_verdacht_berufskrankheit :
    AustrianLawLean.ASVG.Unfallverfahren363.meldepflichtig (.aerztlicherVerdacht ja) = ja ∧
    AustrianLawLean.ASVG.Unfallverfahren363.rechtzeitigGemeldet (.aerztlicherVerdacht ja) ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some nein ∧
    AustrianLawLean.ASVG.Unfallverfahren363.arztStrafrahmen true false = some (44000, 14) := by decide +kernel

/-- § 363 Abs 1 Satz 2 und 3 ASVG: Die Berufskrankheit melden die Dienstgeber, bei Überlassung der Beschäftiger, binnen fünf Tagen. -/
theorem asvg_meldung_berufskrankheit :
    AustrianLawLean.ASVG.Unfallverfahren363.meldepflichtig .berufskrankheit = ja ∧
    AustrianLawLean.ASVG.Unfallverfahren363.meldender .berufskrankheit true = .beschaeftiger ∧
    AustrianLawLean.ASVG.Unfallverfahren363.rechtzeitigGemeldet .berufskrankheit ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some nein := by decide +kernel

end AustrianLawLean.Meldepflichten.ASVG16
