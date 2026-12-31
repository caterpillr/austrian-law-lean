import AustrianLawLean.StmkBSG.Einwand
import AustrianLawLean.Alltagsfristen.Uebersicht

/-!
# Fristen für die Übersichtsseiten: Steiermärkischer Bedienstetenschutz

Die Zeilen der Seite site/fristen.md stehen in site/beitraege/fristen/StmkBSG.md.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Steiermärkischer Bedienstetenschutz (Zeilen der Übersichtsseite Fristen) | `dauer`, `beginn`, `frei`

namespace AustrianLawLean.Alltagsfristen.StmkBSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.StmkBSG.Einwand (einwandRechtzeitig)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Einwände gegen die Bestellung einer Sicherheitsvertrauensperson (§ 9 Abs 1). -/
  | einwand
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einwand => .wochen 4

def beginn : Zeile → Beginn
  | .einwand => .eintrittEreignis

def frei : Zeile → Frei
  | .einwand => .offen

/-- Information am 2. März 2027: am 30. März rechtzeitig, am 31. März verspätet. -/
theorem stmkbsg_einwand_vier_wochen :
    dauer .einwand = .wochen 4 ∧ einwandRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧
    einwandRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkBSG
