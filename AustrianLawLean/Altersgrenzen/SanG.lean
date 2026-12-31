import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SanG.Zulassung

/-!
# Übersicht „Altersgrenzen“: Sanitäter

Zeilen der Seite `site/beitraege/altersgrenzen/SanG.md`, gebunden an `SanG.Zulassung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Sanitäter (§ 27 Abs 1 Z 1) | `sang_ausbildung_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.SanG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | sanitaeterAusbildung
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .sanitaeterAusbildung => 17

def beginn : Zeile → Beginn
  | .sanitaeterAusbildung => .geburtstag

def thema : Zeile → Thema
  | .sanitaeterAusbildung => .schuleAusbildung

/-- § 27 Abs 1 Z 1: am 17. Geburtstag ist das Alter erreicht, am Tag davor nicht. -/
theorem sang_ausbildung_alter_zeile :
    alter .sanitaeterAusbildung = 17 ∧
    AustrianLawLean.SanG.Zulassung.aufnahme ⟨⟨2010, 3, 1⟩, ⟨2027, 3, 1⟩, .ja, .ja, true, .offen⟩ = some .erfuellt ∧
    AustrianLawLean.SanG.Zulassung.aufnahme ⟨⟨2010, 3, 1⟩, ⟨2027, 2, 28⟩, .ja, .ja, true, .offen⟩ = some .fehlt := by decide

end AustrianLawLean.Altersgrenzen.SanG
