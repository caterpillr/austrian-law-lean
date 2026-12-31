import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.LMSVG.Kontrollgebuehren

/-!
# Gebühr bei ausgefallener Schlachtung für die Übersicht (§§ 2 und 5 Abs 4 LMSVG-KoGeV)

Großbetrieb, ein Untersuchungsplatz, ein Erstuntersucher, Werktag tagsüber; Sätze nach den Kundmachungen 2026 und 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: ausgefallene Schlachtung im Großbetrieb (§§ 2 und 5 LMSVG-KoGeV) | `zeileAbsageSchlachtung`

namespace AustrianLawLean.Betraege.KoGeV

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.LMSVG.Kontrollgebuehren

/-- § 5 Abs 4 mit §§ 2 Abs 1 und 2: die Gebühr in Cent. -/
def absageSchlachtung : Jahr → List Nat
  | .j2026 => (absageMitKundmachung ⟨2026, 12, 31⟩).toList
  | .j2027 => (absageMitKundmachung ⟨2027, 1, 1⟩).toList

theorem zeileAbsageSchlachtung : absageSchlachtung .j2026 = [6670] ∧ absageSchlachtung .j2027 = [6880] := by decide

end AustrianLawLean.Betraege.KoGeV
