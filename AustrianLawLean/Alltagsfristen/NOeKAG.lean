import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeKAG.Kostenbeitrag

/-!
# Spitalsrechnung in Niederösterreich für die Fristen-Übersicht (§§ 45a, 47 NÖ KAG)

Die Frist, um eine Rechnung über den Kostenbeitrag zu bestreiten. Dauer und Beginn kommen aus `NOeKAG.Kostenbeitrag.antragBis`;
nach § 33 Abs 2 AVG rückt das Ende auf den nächsten Werktag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rechnung über den Kostenbeitrag bestreiten (§§ 45a, 47 NÖ KAG) | `noekag_spitalsrechnung_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.NOeKAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 47 Abs 4: Antrag auf Entscheidung der Bezirksverwaltungsbehörde. -/
  | spitalRechnungNoe
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .spitalRechnungNoe => .wochen 2

def beginn : Zeile → Beginn
  | .spitalRechnungNoe => .zustellung

def frei : Zeile → Frei
  | .spitalRechnungNoe => .auchHeiligabend

/-- Zwei Wochen ab Zustellung; am freien Tag der nächste Werktag. -/
theorem noekag_spitalsrechnung_zwei_wochen :
    dauer .spitalRechnungNoe = .wochen 2 ∧
    AustrianLawLean.NOeKAG.Kostenbeitrag.antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = true ∧
    AustrianLawLean.NOeKAG.Kostenbeitrag.antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = false ∧
    AustrianLawLean.NOeKAG.Kostenbeitrag.antragBis ⟨2026, 12, 10⟩ = ⟨2026, 12, 28⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.NOeKAG
