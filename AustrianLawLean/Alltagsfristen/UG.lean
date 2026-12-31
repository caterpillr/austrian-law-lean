import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UG.Zulassung
import AustrianLawLean.UG.Universitaetsreife
import AustrianLawLean.UG.Beurlaubung
import AustrianLawLean.UG.Studium

/-!
# Fristen aus dem Universitätsgesetz 2002 für die Übersicht (§§ 61, 62, 65b UG)

Die Zeile der Fristen-Seite zur Einsicht in Aufnahmeverfahren und der Hinweis zu den festen Stichtagen der
Zulassung, Fortsetzung, Mindeststudienleistung und Beurlaubung. Gerechnet wird in `UG.Universitaetsreife.einsichtRechtzeitig` und in `UG.Zulassung`; die
Zulassungsfrist gilt im Modell ab dem Studienjahr 2025/26, die Mindeststudienleistung für Zulassungen ab dem
Wintersemester 2022/23.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einsicht in Aufnahmeverfahren, Zulassung und Meldung an der Universität | `ug_einsicht_drei_monate`, `ug_universitaet_stichtage`

namespace AustrianLawLean.Alltagsfristen.UG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einsicht in die Unterlagen eines Aufnahme- oder Eignungsverfahrens (§ 65b Abs 1). -/
  | einsichtAufnahmeverfahren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einsichtAufnahmeverfahren => .monate 3

def beginn : Zeile → Beginn
  | .einsichtAufnahmeverfahren => .bekanntgabe

def frei : Zeile → Frei
  | .einsichtAufnahmeverfahren => .offen

/-- Bekanntgabe am 1. März 2028: am 1. Juni rechtzeitig, am 2. Juni nicht. -/
theorem ug_einsicht_drei_monate :
    dauer .einsichtAufnahmeverfahren = .monate 3 ∧
    AustrianLawLean.UG.Universitaetsreife.einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 1⟩ = .ja ∧
    AustrianLawLean.UG.Universitaetsreife.einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 2⟩ = .nein := by
  decide +kernel

open AustrianLawLean.UG.Zulassung in
/-- Stichtage 2026/27: Zulassung zu Bachelor und Diplom bis 5. September und 5. Februar (für sonstige Drittstaaten nicht
    diese Frist, für Master ein vom Rektorat festgesetztes Ende), Meldung der Fortsetzung bis 31. Oktober und
    31. März, 16 ECTS in vier Semestern mit Nachfrist bis 31. Oktober bzw. 31. März (Zulassung ab 2022/23, ohne
    Behinderung), Antrag auf Beurlaubung vor Semesterbeginn. -/
theorem ug_universitaet_stichtage :
    zulassungsfristDatum 2026 .winter = ⟨2026, 9, 5⟩ ∧ zulassungsfristDatum 2026 .sommer = ⟨2027, 2, 5⟩ ∧
    nachfristDatum 2026 .winter = ⟨2026, 10, 31⟩ ∧ nachfristDatum 2026 .sommer = ⟨2027, 3, 31⟩ ∧
    allgemeineFristGilt .oesterreich = true ∧ allgemeineFristGilt .sonstigerDrittstaat = false ∧
    meldungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ = .ja ∧
    meldungRechtzeitig argKalender false 2028 .winter ⟨2028, 11, 2⟩ = .nein ∧
    antragRechtzeitig argKalender .masterOderDoktorat .oesterreich 2028 .winter none ⟨2028, 9, 1⟩ ⟨2028, 9, 1⟩ = .offen ∧
    AustrianLawLean.UG.Studium.nachfristEnde .winter = ⟨10, 31⟩ ∧
    AustrianLawLean.UG.Studium.nachfristEnde .sommer = ⟨3, 31⟩ ∧
    AustrianLawLean.UG.Beurlaubung.mindeststand true 2022 4 15 false = .zulassungErloschen ∧
    AustrianLawLean.UG.Beurlaubung.mindeststand true 2022 4 16 false = .erfuellt ∧
    AustrianLawLean.UG.Beurlaubung.mindeststand true 2022 4 0 true = .ausgenommen ∧
    AustrianLawLean.UG.Beurlaubung.antragRechtzeitig argKalender .dienst 2028 .winter ⟨2028, 9, 30⟩ .nein = .ja ∧
    AustrianLawLean.UG.Beurlaubung.antragRechtzeitig argKalender .dienst 2028 .winter ⟨2028, 10, 3⟩ .nein = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.UG
