import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OOePflichtschulorgG.Sprengelfremd
import AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege

/-!
# Fristen nach §§ 47 und 51 Oö. Pflichtschulorganisationsgesetz 1992

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: sprengelfremder Schulbesuch (§ 47) und Einspruch gegen Schulerhaltungsbeiträge (§ 51) | `oo_antrag_zwei_monate`

namespace AustrianLawLean.Alltagsfristen.OOePOG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Bewilligung des sprengelfremden Schulbesuchs (§ 47 Abs 1). -/
  | sprengelfremdAntrag
  /-- Einspruch der Gemeinde gegen die Zahlungsaufforderung (§ 51). -/
  | beitraegeEinspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sprengelfremdAntrag => .monate 2
  | .beitraegeEinspruch => .wochen 2

def beginn : Zeile → Beginn
  | .sprengelfremdAntrag => .rueckwaertsGewollterBeginn
  | .beitraegeEinspruch => .zustellung

/-- `offen`: Keine der beiden Bestimmungen sagt selbst, ob ein Fristende an einem freien Tag rückt; das Modell rechnet eine
    Spanne zwischen den in Betracht kommenden Regeln. -/
def frei : Zeile → Frei
  | .sprengelfremdAntrag => .offen
  | .beitraegeEinspruch => .offen

/-- Beginn am 6. September 2027: Antrag am 6. Juli rechtzeitig, am 7. Juli nicht. -/
theorem oo_antrag_zwei_monate :
    dauer .sprengelfremdAntrag = .monate 2 ∧
    AustrianLawLean.OOePflichtschulorgG.Sprengelfremd.antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 7, 6⟩ = some .ja ∧
    AustrianLawLean.OOePflichtschulorgG.Sprengelfremd.antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 7, 7⟩ = some .nein := by
  decide +kernel

/-- Zustellung am 1. März 2027: Einspruch am 15. März rechtzeitig, am 16. März nicht. -/
theorem oo_einspruch_zwei_wochen :
    dauer .beitraegeEinspruch = .wochen 2 ∧
    AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege.einspruchRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege.einspruchRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.OOePOG
