import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkVolksrechteG.GemeindeAbstimmung

/-!
# Einspruch gegen das Ergebnis einer Volksabstimmung in steirischen Gemeinden (§ 152)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch gegen das Ergebnis einer Volksabstimmung in steirischen Gemeinden (§ 152) | `stmk_einspruch_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.StmkVolksrechteG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vier Wochen nach der Verlautbarung (§ 152 Abs 1). -/
  | einspruchAbstimmung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einspruchAbstimmung => .wochen 4

def beginn : Zeile → Beginn
  | .einspruchAbstimmung => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .einspruchAbstimmung => .offen

/-- Verlautbarung am 4. Jänner 2027: am 1. Februar rechtzeitig, am 2. Februar verspätet. -/
theorem stmk_einspruch_vier_wochen :
    dauer .einspruchAbstimmung = .wochen 4 ∧
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StmkVolksrechteG
