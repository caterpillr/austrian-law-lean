import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkZLG.Zusammenlegung

/-!
# Fristen nach dem ZLG Stmk 1982 (§ 20 Abs 3, § 27 Abs 9, § 37 Abs 1)

## Geltungsbeginn

§ 27 Abs 9 ZLG Stmk 1982 in der gelesenen Fassung seit 1. Jänner 2014; die gebundene Funktion gibt für eine Rechtskraft davor `offen`.
§ 20 Abs 3 und § 37 Abs 1 gelten in der Stammfassung vom 28. Dezember 1982.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: ZLG Stmk 1982, § 20 Abs 3, § 27 Abs 9, § 37 Abs 1 | `stmk_zlg_schaden_frist`, `stmk_zlg_uebernahme_fristen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkZLG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schadenbeschwerde wegen gesetzwidriger Abfindung (§ 27 Abs 9 ZLG 1982). -/
  | schadenbeschwerde
  /-- Antrag auf Neubewertung (§ 20 Abs 3 ZLG 1982). -/
  | neubewertung
  /-- Nachträglicher Wertausgleich (§ 37 Abs 1 ZLG 1982). -/
  | wertausgleich
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schadenbeschwerde => .wochen 4
  | .neubewertung => .monate 2
  | .wertausgleich => .monate 2

def beginn : Zeile → Beginn
  | .schadenbeschwerde => .rechtskraft
  | .neubewertung => .uebergabeSache
  | .wertausgleich => .uebergabeSache

def frei : Zeile → Frei
  | .schadenbeschwerde => .auchHeiligabend
  | .neubewertung => .auchHeiligabend
  | .wertausgleich => .auchHeiligabend

/-- Rechtskraft am 4. Jänner 2027: am 1. Februar ist die Beschwerde rechtzeitig, am 2. Februar nicht. -/
theorem stmk_zlg_schaden_frist :
    dauer .schadenbeschwerde = .wochen 4 ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ ja = ja ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ ja = nein := by
  decide +kernel

/-- Übernahme am 15. März 2027: die zwei Monate enden wegen Samstag und Pfingstmontag erst am 18. Mai. -/
theorem stmk_zlg_uebernahme_fristen :
    dauer .neubewertung = .monate 2 ∧ dauer .wertausgleich = .monate 2 ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.neubewertungsantragRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = ja ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.neubewertungsantragRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = nein ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ true false = ja ∧
    AustrianLawLean.StmkZLG.Zusammenlegung.wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ true false = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkZLG
