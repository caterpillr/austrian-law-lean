import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.MusThG.Pflichten

/-!
# Aufbewahrung der Musiktherapie-Dokumentation für die Übersicht (§ 30 Abs 4 MusThG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Dokumentation der Musiktherapie (§ 30 Abs 4 MusThG) | `zahl_musiktherapie_dokumentation`

namespace AustrianLawLean.Aufbewahrung.MusThG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | dokumentation
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren. -/
def jahre : Zeile → Nat
  | .dokumentation => 10

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .dokumentation => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .dokumentation => .pflicht

/-- Die zehn Jahre am Modell: am zehnten Jahrestag der Aufzeichnung ist sicher aufzubewahren; nach zehn Jahren ab dem Ende der
    Behandlung verlangt § 30 Abs 4 nichts mehr. -/
theorem zahl_musiktherapie_dokumentation :
    jahre .dokumentation = 10 ∧ monateDazu .dokumentation = 0 ∧
    AustrianLawLean.MusThG.Pflichten.aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    AustrianLawLean.MusThG.Pflichten.aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 6, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.MusThG
