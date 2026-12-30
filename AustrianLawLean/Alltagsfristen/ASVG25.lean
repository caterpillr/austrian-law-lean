import AustrianLawLean.ASVG.Uebergang782bis828
import AustrianLawLean.ASVG.NsVerfolgte500

/-!
# Fristen aus dem ASVG für die Übersicht (§ 817 ASVG)

Der Hinweis der Fristen-Seite zum Antrag nach § 817 Abs 2 und 3 mit § 502 Abs 5 ASVG: Ein Antrag bis 31. Dezember 2026 wirkt auf 1. Jänner 2025
zurück. Die Beispiele rechnen mit `ASVG.Uebergang782bis828` und `ASVG.NsVerfolgte500`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag nach § 817 ASVG bis 31. Dezember 2026 | `asvg_817_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ASVG25

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Antrag am 31. Dezember 2026 wirkt auf 1. Jänner 2025, am Tag danach nicht mehr; Auswanderung nach dem 9. Mai 1945 bis 15. Mai 1955. -/
theorem asvg_817_uebersicht :
    AustrianLawLean.ASVG.Uebergang782bis828.beginn817 ⟨2026, 12, 31⟩ = ⟨2025, 1, 1⟩ ∧
    AustrianLawLean.ASVG.Uebergang782bis828.beginn817 ⟨2027, 1, 1⟩ = ⟨2027, 2, 1⟩ ∧
    AustrianLawLean.ASVG.NsVerfolgte500.nachentrichtungAbs5 ja ja ja ja ⟨1955, 5, 15⟩ = ja ∧
    AustrianLawLean.ASVG.NsVerfolgte500.nachentrichtungAbs5 ja ja ja ja ⟨1945, 5, 9⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG25
