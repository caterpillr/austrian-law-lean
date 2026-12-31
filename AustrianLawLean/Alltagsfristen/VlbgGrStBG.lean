import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VlbgGrStBG.Befreiung

/-!
# Fristen aus dem Vorarlberger Gesetz über die zeitliche Befreiung von der Grundsteuer für die Übersicht (§ 4 Abs 1)

Zeile der Fristen-Seite zum Antrag auf Grundsteuerbefreiung. Die Grenzen stammen aus `VlbgGrStBG.wirkt`. Ob ein Fristende an
einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Grundsteuerbefreiung in Vorarlberg | `grundsteuer_antrag_zwei_jahre`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.VlbgGrStBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Grundsteuerbefreiung (§ 4 Abs 1). -/
  | grundsteuerAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .grundsteuerAntrag => .jahre 2

def beginn : Zeile → Beginn
  | .grundsteuerAntrag => .eintrittEreignis

def frei : Zeile → Frei
  | .grundsteuerAntrag => .offen

/-- Vollendung am 10. Mai 2025: Antrag bis 10. Mai 2027 wirkt schon 2026, am 11. Mai erst ab 2027. -/
theorem grundsteuer_antrag_zwei_jahre :
    dauer .grundsteuerAntrag = .jahre 2 ∧
    AustrianLawLean.VlbgGrStBG.wirkt AustrianLawLean.VlbgGrStBG.beispielFall 2026 = .ja ∧
    AustrianLawLean.VlbgGrStBG.wirkt { AustrianLawLean.VlbgGrStBG.beispielFall with antrag := ⟨2027, 5, 11⟩ } 2026 = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VlbgGrStBG
