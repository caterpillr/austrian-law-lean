import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StEG.Verfahren

/-!
# Fristen aus dem StEG 2005 für die Übersicht (§ 8 StEG)

Die Zeile der Fristen-Seite zur Verjährung der Haftentschädigung. Die drei Jahre zeigt ein Grenzbeispiel aus `StEG.Verfahren`; dort stehen
das Mindestjahr nach Rechtskraft, die zehn Jahre, die Hemmung durch die Aufforderung und die Zeitschranke (Freiheitsentzug ab 2005).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Haftentschädigung binnen drei Jahren (§ 8 StEG) | `steg_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.StEG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.StEG.Verfahren (beispielVerjaehrung beispielVerjaehrt)
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verjährung des Ersatzanspruchs nach § 8 Abs 1. -/
  | haftentschaedigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .haftentschaedigung => .jahre 3

def beginn : Zeile → Beginn
  | .haftentschaedigung => .kenntnisTatsachen

def frei : Zeile → Frei
  | .haftentschaedigung => .ohneHeiligabend

/-- Drei Jahre ab Kenntnis (hier 10. Jänner 2026): Am 10. Jänner 2029 ist der Anspruch nicht verjährt, am Tag danach schon. -/
theorem steg_drei_jahre :
    dauer .haftentschaedigung = .jahre 3 ∧
    beispielVerjaehrt beispielVerjaehrung (tagNr 2029 1 10) = some .nein ∧
    beispielVerjaehrt beispielVerjaehrung (tagNr 2029 1 11) = some .ja :=
  ⟨rfl, AustrianLawLean.StEG.Verfahren.grenze_drei_jahre⟩

end AustrianLawLean.Alltagsfristen.StEG
