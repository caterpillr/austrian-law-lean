import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.BiDokG.Loeschfristen

/-!
# Löschfrist der Sozialversicherungsnummer für die Übersicht (§ 4 Abs 7 Satz 1 BiDokG 2020)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Sozialversicherungsnummer in Schul- und Studiendaten | `zahl_bidokg_sv_nummer`

namespace AustrianLawLean.Aufbewahrung.BiDokG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.BiDokG.Loeschfristen

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | svNummer
  deriving DecidableEq, Repr

def jahre : Zeile → Nat
  | .svNummer => 2

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .svNummer => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .svNummer => .pflicht

/-- Abgang am 30. Juni 2026: Der späteste Löschtag ist der 30. Juni 2028. -/
theorem zahl_bidokg_sv_nummer :
    jahre .svNummer = 2 ∧ monateDazu .svNummer = 0 ∧ loeschfristSvNummer ⟨2026, 6, 30⟩ = some ⟨2028, 6, 30⟩ := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.BiDokG
