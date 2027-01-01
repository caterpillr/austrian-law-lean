import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UG.Zulassung
import AustrianLawLean.UG.Universitaetsreife
import AustrianLawLean.UG.Beurlaubung
import AustrianLawLean.UG.Studium
import AustrianLawLean.UG.Pruefungsverfahren
import AustrianLawLean.UG.Studienbeitrag
import AustrianLawLean.UG.StudienbeitragVerfahren
import AustrianLawLean.UG.Pruefungen
import AustrianLawLean.UG.Uebergangsfristen

/-!
# Fristen aus dem Universitätsgesetz 2002 für die Übersicht (§§ 61, 62, 65b, 77, 79, 84, 92, 143 UG)

Die Zeilen der Fristen-Seite zur Einsicht in Aufnahmeverfahren, zur Aufhebung einer Prüfung und zur Einsicht in
Beurteilungsunterlagen, die Stichtage zum Studienbeitrag und der Hinweis zu den festen Stichtagen der
Zulassung, Fortsetzung, Mindeststudienleistung und Beurlaubung; dazu der Abschluss alter Universitätslehrgänge (§ 143 Abs 88
und 96). Gerechnet wird in `UG.Universitaetsreife.einsichtRechtzeitig` und in `UG.Zulassung`; die
Zulassungsfrist gilt im Modell ab dem Studienjahr 2025/26, die Mindeststudienleistung für Zulassungen ab dem
Wintersemester 2022/23.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einsicht in Aufnahmeverfahren, Prüfungen, Zulassung, Meldung und Studienbeitrag an der Universität | `ug_einsicht_drei_monate`, `ug_universitaet_stichtage`, `ug_pruefung_vier_wochen`, `ug_studienbeitrag_stichtage`, `ug_praktikum_zwei_wochen`, `ug_lehrgang_abschluss`

namespace AustrianLawLean.Alltagsfristen.UG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einsicht in die Unterlagen eines Aufnahme- oder Eignungsverfahrens (§ 65b Abs 1). -/
  | einsichtAufnahmeverfahren
  /-- Aufhebung einer Prüfung wegen schweren Mangels (§ 79 Abs 1). -/
  | pruefungAufhebung
  /-- Einsicht in Beurteilungsunterlagen (§ 79 Abs 5, § 84 Abs 2). -/
  | einsichtBeurteilung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einsichtAufnahmeverfahren => .monate 3
  | .pruefungAufhebung => .wochen 4
  | .einsichtBeurteilung => .monate 6

def beginn : Zeile → Beginn
  | .einsichtAufnahmeverfahren => .bekanntgabe
  | .pruefungAufhebung => .bekanntgabe
  | .einsichtBeurteilung => .bekanntgabe

def frei : Zeile → Frei
  | .einsichtAufnahmeverfahren => .offen
  | .pruefungAufhebung => .offen
  | .einsichtBeurteilung => .offen

/-- Bekanntgabe am 1. März 2028: am 1. Juni rechtzeitig, am 2. Juni nicht. -/
theorem ug_einsicht_drei_monate :
    dauer .einsichtAufnahmeverfahren = .monate 3 ∧
    AustrianLawLean.UG.Universitaetsreife.einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 1⟩ = .ja ∧
    AustrianLawLean.UG.Universitaetsreife.einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 2⟩ = .nein := by
  decide +kernel

/-- Prüfung: Bekanntgabe am 11. Jänner 2027, Antrag am 8. Februar rechtzeitig, am 9. nicht; Einsicht: Bekanntgabe am 12. Jänner
    2027, am 12. Juli rechtzeitig, am 13. nicht. -/
theorem ug_pruefung_vier_wochen :
    dauer .pruefungAufhebung = .wochen 4 ∧ dauer .einsichtBeurteilung = .monate 6 ∧
    AustrianLawLean.UG.Pruefungsverfahren.antragFrist ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = .ja ∧
    AustrianLawLean.UG.Pruefungsverfahren.antragFrist ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = .nein ∧
    AustrianLawLean.UG.Pruefungsverfahren.einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = .ja ∧
    AustrianLawLean.UG.Pruefungsverfahren.einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = .nein := by
  decide +kernel

/-- Studienbeitrag: letzte Tage für Erlass und Rückerstattung. -/
theorem ug_studienbeitrag_stichtage :
    AustrianLawLean.UG.Studienbeitrag.erlassAntragBis .winter = ⟨9, 30⟩ ∧
    AustrianLawLean.UG.Studienbeitrag.erlassAntragBis .sommer = ⟨2, 28⟩ ∧
    AustrianLawLean.UG.Studienbeitrag.rueckerstattungAntragBis .winter = ⟨2, 28⟩ ∧
    AustrianLawLean.UG.Studienbeitrag.rueckerstattungAntragBis .sommer = ⟨9, 30⟩ ∧
    AustrianLawLean.UG.StudienbeitragVerfahren.antragsEndeBeurlaubung .winter 2027 = ⟨2028, 2, 29⟩ ∧
    AustrianLawLean.UG.StudienbeitragVerfahren.antragsEndeBeurlaubung .sommer 2028 = ⟨2028, 9, 30⟩ ∧
    (⟨2027, (AustrianLawLean.UG.Studienbeitrag.erlassAntragBis .winter).monat,
      (AustrianLawLean.UG.Studienbeitrag.erlassAntragBis .winter).tag⟩ : AustrianLawLean.Grundlagen.Datum) = ⟨2027, 9, 30⟩ := by
  decide

/-- Praktikum im Lehramt: Beurteilung am 1. März 2027, Antrag am 15. März rechtzeitig, am 16. nicht; die zweite
    Wiederholung gibt es nur bei unverschuldetem Versäumen. -/
theorem ug_praktikum_zwei_wochen :
    AustrianLawLean.UG.Pruefungen.praktikumAntragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.UG.Pruefungen.praktikumAntragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    AustrianLawLean.UG.Pruefungen.praktikumWiederholungen true true .ja ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) true = .zweimal ∧
    AustrianLawLean.UG.Pruefungen.praktikumWiederholungen true true .nein ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) true = .einmal := by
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

open AustrianLawLean.UG.Uebergangsfristen in
/-- Alte Universitätslehrgänge mit zwei Semestern Studienzeit: Zulassung bis 30. September 2023 (Abs 88), Abschluss bis
    30. September 2026; Zulassung bis 30. September 2024 (Abs 96), Abschluss bis 30. September 2027. -/
theorem ug_lehrgang_abschluss :
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 none ⟨2026, 9, 30⟩ = .ja ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 none ⟨2026, 10, 2⟩ = .nein ∧
    abschlussRechtzeitig .abs96 ⟨2024, 9, 30⟩ 12 none ⟨2027, 9, 30⟩ = .ja ∧
    abschlussRechtzeitig .abs96 ⟨2024, 9, 30⟩ 12 none ⟨2027, 10, 2⟩ = .nein ∧
    (zulassungsende .abs88).folgetag = ⟨2023, 10, 1⟩ ∧ (zulassungsende .abs96).folgetag = ⟨2024, 10, 1⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.UG
