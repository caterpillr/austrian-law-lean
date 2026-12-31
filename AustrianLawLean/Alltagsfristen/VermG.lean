import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VermG.Fristen

/-!
# Fristen nach dem Vermessungsgesetz für die Übersicht (§ 5 Abs 1 und 3 VermG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schadloshaltung nach dem Vermessungsgesetz | `vermg_schadloshaltung_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.VermG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 5 Abs 1. -/
  | schadloshaltung
  /-- § 5 Abs 3. -/
  | festsetzungsantrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schadloshaltung => .jahre 1
  | .festsetzungsantrag => .monate 3

def beginn : Zeile → Beginn
  | .schadloshaltung => .eintrittEreignis
  | .festsetzungsantrag => .zustellung

def frei : Zeile → Frei
  | .schadloshaltung | .festsetzungsantrag => .offen

/-- Das rechnerische Ende ist im Modell ein Jahr nach dem Beginn. -/
theorem vermg_schadloshaltung_ein_jahr (b : Datum) :
    dauer .schadloshaltung = .jahre 1 ∧ AustrianLawLean.VermG.Fristen.fallfristRechnerisch b = b.plusJahre 1 := ⟨rfl, rfl⟩

/-- Ein Bescheid, zugestellt am 1. März 2027: Der Antrag am 1. Juni 2027 ist rechtzeitig, am 2. Juni nicht mehr. -/
theorem vermg_festsetzungsantrag_drei_monate :
    dauer .festsetzungsantrag = .monate 3 ∧
    AustrianLawLean.VermG.Fristen.festsetzungsantragRechtzeitig .keine ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.VermG.Fristen.festsetzungsantragRechtzeitig .keine ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VermG
