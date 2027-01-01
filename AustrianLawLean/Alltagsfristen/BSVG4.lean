import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.KvMutterschaft

/-!
# Fristen aus der Krankenversicherung der Bauern für die Übersicht (§ 98 BSVG)

Zeile der Fristen-Seite zur Meldung der Schwangerschaft. Dauer und Beginn stammen aus `BSVG.KvMutterschaft`. Ob ein
Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schwangerschaft bei der Bauernversicherung melden (§ 98 BSVG) | `bsvg4_schwangerschaft_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG4

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Schwangerschaft melden (§ 98 Abs 6). -/
  | bsvgSchwangerschaftMelden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgSchwangerschaftMelden => .monate 3

def beginn : Zeile → Beginn
  | .bsvgSchwangerschaftMelden => .geburtstermin

def frei : Zeile → Frei
  | .bsvgSchwangerschaftMelden => .offen

open AustrianLawLean.BSVG.KvMutterschaft in
/-- Drei Monate rückwärts vom Termin: am letzten Tag rechtzeitig, später nicht. -/
theorem bsvg4_schwangerschaft_frist :
    dauer .bsvgSchwangerschaftMelden = .monate 3 ∧
    schwangerschaftGemeldet ⟨2027, 6, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧
    schwangerschaftGemeldet ⟨2027, 6, 26⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG4
