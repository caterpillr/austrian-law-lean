import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkHebAG.Pruefintervalle

/-!
# Überprüfung von Aufzügen in der Steiermark (§ 9 Steiermärkisches Hebeanlagengesetz 2015)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Das Steiermärkische Hebeanlagengesetz 2015 ist in der seit 1. Mai 2016 geltenden Fassung modelliert (§ 26 Abs 1). Für frühere Tage ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfungen von Aufzügen in der Steiermark (§ 9 Hebeanlagengesetz 2015) | `stmk_aufzug_ein_tragmittel`

namespace AustrianLawLean.Alltagsfristen.StHebAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Lastträger an nur einem Tragmittel (§ 9 Abs 2 und 4). -/
  | einTragmittel
  /-- Nicht betretbarer Kleingüteraufzug (§ 9 Abs 3). -/
  | kleingueter
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einTragmittel => .monate 6
  | .kleingueter => .jahre 3

def beginn : Zeile → Beginn
  | .einTragmittel | .kleingueter => .stichtag

def frei : Zeile → Frei
  | .einTragmittel | .kleingueter => .offen

/-- Ein Tragmittel: sechs Monate, mit drei Monaten Verlängerung ab dem Stichtag 10. August 2026 bis 10. November. -/
theorem stmk_aufzug_ein_tragmittel :
    dauer .einTragmittel = .monate 6 ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.intervallMonate (.aufzug true) = some 6 ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = ja ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = nein := by decide +kernel

/-- Nicht betretbarer Kleingüteraufzug: alle drei Jahre, ohne Verlängerung über den Stichtag hinaus. -/
theorem stmk_aufzug_kleingueter :
    dauer .kleingueter = .jahre 3 ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.intervallMonate (.gueterNichtBetretbar true) = some 36 ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = ja ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = nein := by decide +kernel

/-- Vor dem 1. Mai 2016: `offen`. -/
example : AustrianLawLean.StmkHebAG.Pruefintervalle.rechtzeitig (.aufzug true) ⟨2016, 4, 30⟩ ⟨2016, 4, 30⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.StHebAG
