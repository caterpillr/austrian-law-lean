import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.BiDokG.Loeschfristen

/-!
# Löschfrist der Sozialversicherungsnummer für die Übersicht (§ 4 Abs 7 Satz 1, § 6 Abs 2 BiDokG 2020)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Sozialversicherungsnummer in Schul- und Studiendaten | `zahl_bidokg_sv_nummer`, `zahl_bidokg_datenverbund_antrag`

namespace AustrianLawLean.Aufbewahrung.BiDokG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.BiDokG.Loeschfristen

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | svNummer
  /-- § 6 Abs 2 Satz 3: Löschen im Datenverbund der Schulen auf Antrag. -/
  | datenverbundAntrag
  deriving DecidableEq, Repr

def jahre : Zeile → Nat
  | .svNummer => 2
  | .datenverbundAntrag => 0

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .svNummer => 0
  | .datenverbundAntrag => 12

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .svNummer => .pflicht
  | .datenverbundAntrag => .pflicht

/-- Abgang am 30. Juni 2026: Der späteste Löschtag ist der 30. Juni 2028. -/
theorem zahl_bidokg_sv_nummer :
    jahre .svNummer = 2 ∧ monateDazu .svNummer = 0 ∧ loeschfristSvNummer ⟨2026, 6, 30⟩ = some ⟨2028, 6, 30⟩ := by
  decide +kernel

/-- Schulende am 4. Juli 2025: Ein Antrag am 3. Juli 2026 verlangt noch keine Löschung, einer am 5. Juli 2026 schon; frühestens
    zwölf Monate nach dem Schulende. -/
theorem zahl_bidokg_datenverbund_antrag :
    jahre .datenverbundAntrag = 0 ∧ monateDazu .datenverbundAntrag = 12 ∧
    loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 3⟩ = .nein ∧ loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 5⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.BiDokG
