import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BAO.Aussetzung212a

/-!
# Fristen aus dem BAO für die Übersicht (§ 212a Abs 7 BAO)

Die Zeile der Fristen-Seite. Dauer und Beginn kommen aus dem Modell `BAO.Aussetzung212a`; der Satz unten vergleicht sie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: § 212a Abs 7 BAO | `bao_nachfrist_nach_abweisung_ein_monat`

namespace AustrianLawLean.Alltagsfristen.BAO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 212a Abs 7 BAO. -/
  | nachAbgewiesenerAussetzung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .nachAbgewiesenerAussetzung => .monate 1

def beginn : Zeile → Beginn
  | .nachAbgewiesenerAussetzung => .bekanntgabe

def frei : Zeile → Frei
  | .nachAbgewiesenerAussetzung => .auchHeiligabend

/-- Die Dauer der Zeile ist die des Modells. -/
theorem bao_nachfrist_nach_abweisung_ein_monat (k : AustrianLawLean.AVG.Fristen.Kalender) (b : AustrianLawLean.AVG.Fristen.Datum) :
    dauer .nachAbgewiesenerAussetzung = .monate 1 ∧
    AustrianLawLean.BAO.Aussetzung212a.nachfristNachAbweisungEnde k true false b =
      some (AustrianLawLean.BAO.Fristen.fristEnde k (.monate (dauer .nachAbgewiesenerAussetzung).zahl) b) := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.Alltagsfristen.BAO
