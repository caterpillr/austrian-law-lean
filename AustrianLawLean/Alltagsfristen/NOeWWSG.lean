import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeWWSG.Elementarholz

/-!
# Elementarholz in Niederösterreich für die Übersicht (§ 37 Abs 1 NÖ WWSG)

Die Zeile der Fristen-Seite zur Meldung eines Elementarschadens durch Holzbezugsberechtigte. Beim Heimgut läuft die Frist ab dem
Elementarereignis, bei anderen Bauten ab der Kenntnis vom Schaden (`NOeWWSG.Elementarholz`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Elementarschaden für den Holzbezug melden (§ 37 NÖ WWSG) | `noe_elementarholz_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.NOeWWSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Meldung des Elementarereignisses an den Verpflichteten (§ 37 Abs 1). -/
  | elementarschadenMelden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .elementarschadenMelden => .wochen 4

def beginn : Zeile → Beginn
  | .elementarschadenMelden => .eintrittEreignis

def frei : Zeile → Frei
  | .elementarschadenMelden => .offen

open AustrianLawLean.NOeWWSG.Elementarholz in
/-- Heimgut betroffen, Ereignis am 1. Jänner 2027: Meldung am 29. Jänner rechtzeitig, am 30. Jänner nicht mehr. -/
theorem noe_elementarholz_vier_wochen :
    dauer .elementarschadenMelden = .wochen 4 ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 29⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 30⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.NOeWWSG
