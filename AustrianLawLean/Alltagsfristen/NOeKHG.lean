import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeKHG.Entschaedigung

/-!
# NÖ Katastrophenhilfe: Entschädigung geltend machen (§ 21 Abs 2)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Entschädigung nach Katastropheneinsatz (§ 21 NÖ KatHG 2016) | `noekhg_entschaedigung_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.NOeKHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftlich geltend machen. -/
  | entschaedigungGeltendMachen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigungGeltendMachen => .jahre 1

def beginn : Zeile → Beginn
  | .entschaedigungGeltendMachen => .eintrittEreignis

def frei : Zeile → Frei
  | .entschaedigungGeltendMachen => .offen

/-- Ein Jahr ab dem Ende der Katastrophe: am Jahrestag rechtzeitig, am Tag danach nicht. Eine Folge der Verspätung nennt das Gesetz
    nicht: der Gerichtsweg bleibt dann `offen`. -/
theorem noekhg_entschaedigung_ein_jahr :
    dauer .entschaedigungGeltendMachen = .jahre 1 ∧ AustrianLawLean.NOeKHG.Entschaedigung.geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧
    AustrianLawLean.NOeKHG.Entschaedigung.geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein ∧
    AustrianLawLean.NOeKHG.Entschaedigung.gerichtsweg ⟨2029, 3, 2⟩ ⟨2030, 3, 3⟩ .nein .nein = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOeKHG
