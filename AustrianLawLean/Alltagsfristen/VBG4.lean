import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Abfertigung
import AustrianLawLean.VBG.Ausbildungskosten

/-!
# Fristen der Vertragsbediensteten des Bundes für die Übersicht (§§ 30a, 84 VBG)

Die Zeilen der Fristen-Seite: Selbstkündigung nach der Geburt eines Kindes mit alter Abfertigung (`VBG.Abfertigung.anlassWahrt`) und die
sechsmonatige Sperre der Folgebeschäftigung (`VBG.Ausbildungskosten.pruefeFolgetaetigkeit`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Abfertigung bei Selbstkündigung nach Geburt und Folgebeschäftigung (§§ 30a, 84 VBG) | `vbg_frist_abfertigung_nach_geburt`, `vbg_frist_folgebeschaeftigung`

namespace AustrianLawLean.Alltagsfristen.VBG4

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Selbstkündigung nach der Geburt (§ 84 Abs 3 Z 2 lit a). -/
  | vbgAbfertigungGeburt
  /-- Sperre der Folgebeschäftigung (§ 30a Abs 1). -/
  | vbgFolgebeschaeftigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vbgAbfertigungGeburt | .vbgFolgebeschaeftigung => .monate 6

def beginn : Zeile → Beginn
  | .vbgAbfertigungGeburt => .entbindung
  | .vbgFolgebeschaeftigung => .ausscheiden

def frei : Zeile → Frei
  | .vbgAbfertigungGeburt => .offen
  | .vbgFolgebeschaeftigung => .keine

/-- Sechs Monate nach der Geburt: am Tag mit derselben Zahl noch rechtzeitig, am Tag danach nicht. -/
theorem vbg_frist_abfertigung_nach_geburt :
    dauer .vbgAbfertigungGeburt = .monate 6 ∧
    AustrianLawLean.VBG.Abfertigung.anlassWahrt (.kind ⟨2027, 1, 10⟩ true false true) ⟨2027, 7, 10⟩ false false = true ∧
    AustrianLawLean.VBG.Abfertigung.anlassWahrt (.kind ⟨2027, 1, 10⟩ true false true) ⟨2027, 7, 11⟩ false false = false := by decide +kernel

/-- Sechs Monate nach dem Ende: am letzten Tag verboten, am Tag danach nicht mehr erfasst. -/
theorem vbg_frist_folgebeschaeftigung :
    dauer .vbgFolgebeschaeftigung = .monate 6 ∧
    AustrianLawLean.VBG.Ausbildungskosten.pruefeFolgetaetigkeit 24700
      { AustrianLawLean.VBG.Ausbildungskosten.muster with taetigkeitAm := ⟨2027, 2, 28⟩ } = .verboten 1500000 ∧
    AustrianLawLean.VBG.Ausbildungskosten.pruefeFolgetaetigkeit 24700
      { AustrianLawLean.VBG.Ausbildungskosten.muster with taetigkeitAm := ⟨2027, 3, 1⟩ } = .nichtErfasst := by decide +kernel

end AustrianLawLean.Alltagsfristen.VBG4
