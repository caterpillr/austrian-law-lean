import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.MMHmG.Ergaenzung

/-!
# Aufbewahrung der Masseurdokumentation für die Übersicht (§ 3 Abs 3 MMHmG)

Das Gesetz nennt den Beginn der zehn Jahre nicht; die Seite rechnet vorsichtshalber ab dem Ende der Behandlung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Dokumentation der Masseure und Heilmasseure (§ 3 Abs 3 MMHmG) | `zahl_masseurdokumentation`

set_option autoImplicit false

namespace AustrianLawLean.Aufbewahrung.MMHmG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | masseurdokumentation
  deriving DecidableEq, Repr

/-- Dauer in Jahren. -/
def jahre : Zeile → Nat
  | .masseurdokumentation => 10

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .masseurdokumentation => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .masseurdokumentation => .pflicht

/-- Vor Ablauf von zehn Jahren ab Eintrag ist aufzubewahren, nach zehn Jahren ab Behandlungsende nicht mehr. -/
theorem zahl_masseurdokumentation :
    jahre .masseurdokumentation = 10 ∧
    AustrianLawLean.MMHmG.Ergaenzung.aufzubewahrenW ⟨2019, 3, 10⟩ ⟨2019, 6, 20⟩ ⟨2029, 3, 9⟩ = ja ∧
    AustrianLawLean.MMHmG.Ergaenzung.aufzubewahrenW ⟨2019, 3, 10⟩ ⟨2019, 6, 20⟩ ⟨2029, 6, 21⟩ = nein := by decide +kernel

end AustrianLawLean.Aufbewahrung.MMHmG
