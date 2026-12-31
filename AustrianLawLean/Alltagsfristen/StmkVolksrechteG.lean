import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkVolksrechteG.GemeindeBefragung
import AustrianLawLean.StmkVolksrechteG.LandesEinspruch
import AustrianLawLean.StmkVolksrechteG.LandesBefragung

/-!
# Einsprüche in steirischen Gemeinden (§§ 120, 152, 174) und auf Landesebene (§§ 34, 79, 107)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch gegen das Ergebnis einer Volksabstimmung in steirischen Gemeinden (§ 152), Volksbefragung (§ 174) und Initiative (§ 120) | `stmk_einspruch_vier_wochen`, `stmk_einspruch_freier_tag`

namespace AustrianLawLean.Alltagsfristen.StmkVolksrechteG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vier Wochen nach der Verlautbarung (§ 152 Abs 1). -/
  | einspruchAbstimmung
  /-- Vier Wochen nach der Verlautbarung des Ergebnisses (§ 174 Abs 1). -/
  | einspruchBefragung
  /-- Vier Wochen nach der Verlautbarung der Entscheidung (§ 120 Abs 1). -/
  | einspruchInitiative
  /-- Land: Einspruch nach § 34 und § 79. -/
  | einspruchLandBegehrenAbstimmung
  /-- Land: Einspruch nach § 107. -/
  | einspruchLandBefragung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einspruchAbstimmung => .wochen 4
  | .einspruchBefragung => .wochen 4
  | .einspruchInitiative => .wochen 4
  | .einspruchLandBegehrenAbstimmung => .wochen 4
  | .einspruchLandBefragung => .wochen 4

def beginn : Zeile → Beginn
  | .einspruchAbstimmung => .kundmachungGemeindeamt
  | .einspruchBefragung => .kundmachungGemeindeamt
  | .einspruchInitiative => .bekanntgabe
  | .einspruchLandBegehrenAbstimmung => .eintrittEreignis
  | .einspruchLandBefragung => .eintrittEreignis

def frei : Zeile → Frei
  | .einspruchAbstimmung => .ohneHeiligabend
  | .einspruchBefragung => .ohneHeiligabend
  | .einspruchInitiative => .ohneHeiligabend
  | .einspruchLandBegehrenAbstimmung => .ohneHeiligabend
  | .einspruchLandBefragung => .ohneHeiligabend

/-- Verlautbarung am 4. Jänner 2027: am 1. Februar rechtzeitig, am 2. Februar verspätet. -/
theorem stmk_einspruch_vier_wochen :
    dauer .einspruchAbstimmung = .wochen 4 ∧
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-- Befragung und Initiative: am 28. Tag rechtzeitig, am 29. verspätet. -/
theorem stmk_einspruch_befragung_initiative :
    dauer .einspruchBefragung = .wochen 4 ∧ dauer .einspruchInitiative = .wochen 4 ∧
    AustrianLawLean.StmkVolksrechteG.befragungEinspruchZulaessig false false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.befragungEinspruchZulaessig false false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    AustrianLawLean.StmkVolksrechteG.initiativeEinspruchZulaessig false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.initiativeEinspruchZulaessig false 20 ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-- Fällt das Ende auf einen Samstag (30. Jänner 2027), ist der Montag rechtzeitig (§ 190 mit § 33 Abs 2 AVG); der 24. Dezember zählt. -/
theorem stmk_einspruch_freier_tag :
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.befragungEinspruchZulaessig false false 20 ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.initiativeEinspruchZulaessig false 20 ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.initiativeEinspruchZulaessig false 20 ⟨2027, 1, 2⟩ ⟨2027, 2, 2⟩ = .nein ∧
    AustrianLawLean.StmkVolksrechteG.abstimmungEinspruchZulaessig 20 ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = .nein := by decide +kernel

/-- Land (§§ 34, 79, 107): Verlautbarung am 4. Jänner 2027, der 1. Februar ist der letzte Tag. -/
theorem stmk_einspruch_land_fristen :
    dauer .einspruchLandBegehrenAbstimmung = .wochen 4 ∧ dauer .einspruchLandBefragung = .wochen 4 ∧
    AustrianLawLean.StmkVolksrechteG.einspruchBegehren (.stimmberechtigte 200) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.einspruchBegehren (.stimmberechtigte 200) ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    AustrianLawLean.StmkVolksrechteG.einspruchAbstimmung (.stimmberechtigte 200) .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkVolksrechteG.einspruchBefragung (.stimmberechtigte 200) .landesregierung ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkVolksrechteG
