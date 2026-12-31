import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkZLG.Zusammenlegung

/-!
# Frist zur Schadenbeschwerde nach § 27 Abs 9 ZLG Stmk 1982

## Geltungsbeginn

§ 27 Abs 9 ZLG Stmk 1982 in der gelesenen Fassung seit 1. Jänner 2014; die gebundene Funktion gibt für eine Rechtskraft davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Frist zur Schadenbeschwerde nach § 27 Abs 9 ZLG Stmk 1982 | `stmk_zlg_schaden_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkZLG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schadenbeschwerde wegen gesetzwidriger Abfindung (§ 27 Abs 9 ZLG 1982). -/
  | schadenbeschwerde
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schadenbeschwerde => .wochen 4

def beginn : Zeile → Beginn
  | .schadenbeschwerde => .rechtskraft

def frei : Zeile → Frei
  | .schadenbeschwerde => .auchHeiligabend

/-- Rechtskraft am 4. Jänner 2027: am 1. Februar ist die Beschwerde rechtzeitig, am 2. Februar nicht. -/
theorem stmk_zlg_schaden_frist :
    dauer .schadenbeschwerde = .wochen 4 ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ ja = ja ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ ja = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkZLG
