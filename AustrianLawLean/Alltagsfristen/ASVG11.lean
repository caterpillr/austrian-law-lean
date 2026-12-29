import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.AusgleichszulageFeststellung

/-!
# Frist zum Jahresausgleich der Ausgleichszulage für die Übersicht (§ 296 Abs 5 ASVG)

Die Zeile der Fristen-Seite. Dauer und Ende kommen aus `ASVG.AusgleichszulageFeststellung.jahresausgleichRechtzeitig`. Ob der
31. März an einem freien Tag rückt, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Jahresausgleich der Ausgleichszulage bis 31. März (§ 296 ASVG) | `asvg_frist_jahresausgleich`

namespace AustrianLawLean.Alltagsfristen.ASVG11

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Jahresausgleich der Ausgleichszulage (§ 296 Abs 5). -/
  | jahresausgleichAz
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .jahresausgleichAz => .monate 3

def beginn : Zeile → Beginn
  | .jahresausgleichAz => .eintrittEreignis

def frei : Zeile → Frei
  | .jahresausgleichAz => .offen

/-- Drei Monate nach dem Jahresende, bis 31. März; der 1. April ist zu spät. -/
theorem asvg_frist_jahresausgleich :
    dauer .jahresausgleichAz = .monate 3 ∧
    AustrianLawLean.ASVG.AusgleichszulageFeststellung.jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    AustrianLawLean.ASVG.AusgleichszulageFeststellung.jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG11
