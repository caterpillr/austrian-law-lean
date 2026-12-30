import AustrianLawLean.Grundlagen.Datum

/-!
# Studienbeihilfe: Antragsfrist, Studium nach Abschluss, Zuverdienstgrenze (§§ 15, 29, 39 StudFG)

Fassung: RIS, Studienförderungsgesetz 1992 (Gesetzesnummer `10009824`), geltende Fassung am 30. Dezember 2026: § 15 (`NOR40244261`), § 29 (`NOR40244270`), § 39 (`NOR40244275`). Zum 1. Jänner 2027 und 1. September 2027 sind sie unverändert.
Studienbeihilfen-Valorisierungsverordnung 2026 (BGBl. II Nr. 221/2026): Zuverdienstgrenze für das Kalenderjahr 2026: 17 677 Euro (§ 2, in Kraft ab 1. Jänner 2027).

## Befunde

* **Befund:** Wer die Antragsfrist versäumt, bekommt die Beihilfe noch ab dem Monat der Antragstellung (§ 39 Abs 2 Satz 3). Gegen die Versäumung ist ein Antrag auf Wiedereinsetzung zulässig (§ 39 Abs 8).
* **Befund:** Nach einem Bachelor gibt es für den Master Studienbeihilfe nur, wenn er spätestens 30 Monate danach begonnen wurde und die Studienzeit um nicht mehr als drei Semester überschritten war (§ 15 Abs 2).

## Nicht modelliert

* Die Verlängerung der Fristen des § 15 durch Präsenzdienst, Krankheit, Schwangerschaft oder Kinderbetreuung (Abs 5), die Zeit für den zweiten Studienabschnitt (Abs 3 Z 2 im Einzelnen und Abs 4).
* Die Höhe der Zuverdienstgrenze für 2027: Sie ist noch nicht festgesetzt.

* @nicht-modelliert 10009824/p15/abs1: Berücksichtigung von Vorstudien bei der Anspruchsdauer.
* @nicht-modelliert 10009824/p15/abs5: Verlängerung der Fristen durch Dienst, Krankheit, Schwangerschaft oder Kind.
* @nicht-modelliert 10009824/p39/abs1: Antragsprinzip und Fortwirkung des Antrags.
* @nicht-modelliert 10009824/p39/abs2/satz4: Anträge vor Fristbeginn gelten ab dem ersten Tag der Frist.
* @nicht-modelliert 10009824/p39/abs2/satz5: Rechtzeitigkeit durch nachweisliche Aufgabe am letzten Tag.
* @nicht-modelliert 10009824/p39/abs3: Zuständige Stelle.
* @nicht-modelliert 10009824/p39/abs4: Formblätter.
* @nicht-modelliert 10009824/p39/abs5: Angaben und elektronisches Verfahren.
* @nicht-modelliert 10009824/p39/abs6: Verfahrensregeln, nicht Teil der Fristrechnung.
* @nicht-modelliert 10009824/p39/abs7: Verfahrensregeln, nicht Teil der Fristrechnung.
* @nicht-modelliert 10009824/p39/abs8: Verfahrensregeln, nicht Teil der Fristrechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 29, 39 StudFG | `antragsfenster_grenzen`, `spaet_ab_monat`, `master_grenzen`, `zuverdienst_aliquot`

namespace AustrianLawLean.StudFG.Antrag

open AustrianLawLean.Grundlagen (Datum)

/-- § 39 Abs 2 Satz 1: Liegt das Datum in der Antragsfrist eines Semesters? Wintersemester 20. September bis 15. Dezember, Sommersemester 20. Februar bis 15. Mai.
    @key p39/abs2/satz1 -/
def inAntragsfrist (d : Datum) : Bool :=
  Datum.le ⟨d.jahr, 9, 20⟩ d && Datum.le d ⟨d.jahr, 12, 15⟩ || (Datum.le ⟨d.jahr, 2, 20⟩ d && Datum.le d ⟨d.jahr, 5, 15⟩)

/-- § 39 Abs 2 Satz 2 bis 4: Ab wann wirkt ein Antrag? -/
inductive Wirkung where
  /-- Innerhalb oder vor der Frist: ab Beginn des Auszahlungszeitraums. -/
  | abSemesterbeginn
  /-- Nach der Frist: ab dem Monat der Antragstellung. -/
  | abAntragsmonat
  deriving DecidableEq, Repr

/-- § 39 Abs 2 Satz 2 bis 4: `rechtzeitig` heißt, spätestens am letzten Tag der Frist eingebracht oder nachweislich zur Post gegeben.
    * @key p39/abs2/satz2
    * @key p39/abs2/satz3 -/
def wirkung (rechtzeitig : Bool) : Wirkung := if rechtzeitig then .abSemesterbeginn else .abAntragsmonat

/-- § 15 Abs 2: Studienbeihilfe für ein Master- oder kombiniertes Studium trotz Bachelor: spätestens 30 Monate danach aufgenommen und Studienzeit um höchstens drei Semester überschritten.
    * @key p15/abs2/satz1
    * @key p15/abs2/z1
    * @key p15/abs2/z2 -/
def masterTrotzBachelor (monateSeitAbschluss semesterUeberschritten : Nat) : Bool :=
  decide (monateSeitAbschluss ≤ 30) && decide (semesterUeberschritten ≤ 3)

/-- § 15 Abs 3: Doktorat trotz Abschluss: spätestens 24 Monate danach; `drei` und `zwei` sind die Überschreitungen in Semestern (Diplomabschnitte oder Bachelor, danach Master).
    * @key p15/abs3/satz1
    * @key p15/abs3/z1
    * @key p15/abs3/z2 -/
def doktoratTrotzAbschluss (monateSeitAbschluss ueberDiplomOderBachelor ueberMaster : Nat) : Bool :=
  decide (monateSeitAbschluss ≤ 24) && decide (ueberDiplomOderBachelor ≤ 3) && decide (ueberMaster ≤ 2)

/-- § 15 Abs 4: Wurde für den zweiten oder dritten Studienabschnitt eines Vorstudiums Beihilfe bezogen, besteht außer in den
    Fällen des § 17 Abs 2 kein Anspruch.
    @key p15/abs4/satz1 -/
def vorstudiumAbschnittErlaubt (bezogenZweiterOderDritter ausnahmeAbs2 : Bool) : Bool := !bezogenZweiterOderDritter || ausnahmeAbs2

/-- Die Zuverdienstgrenze für das Kalenderjahr 2026 in Euro (BGBl. II Nr. 221/2026 § 2), anteilig für `monate` Monate mit Studienbeihilfe (§ 29 Satz 1), auf ganze Euro abgerundet.
    @key p29 -/
def zuverdienstgrenze2026 (monate : Nat) : Nat := 17677 * min monate 12 / 12

theorem antragsfenster_grenzen :
    inAntragsfrist ⟨2026, 9, 19⟩ = false ∧ inAntragsfrist ⟨2026, 9, 20⟩ = true ∧ inAntragsfrist ⟨2026, 12, 15⟩ = true ∧ inAntragsfrist ⟨2026, 12, 16⟩ = false ∧
    inAntragsfrist ⟨2027, 2, 19⟩ = false ∧ inAntragsfrist ⟨2027, 2, 20⟩ = true ∧ inAntragsfrist ⟨2027, 5, 15⟩ = true ∧ inAntragsfrist ⟨2027, 5, 16⟩ = false := by
  decide

theorem spaet_ab_monat : wirkung false = .abAntragsmonat ∧ wirkung true = .abSemesterbeginn := by decide

theorem master_grenzen :
    masterTrotzBachelor 30 3 = true ∧ masterTrotzBachelor 31 0 = false ∧ masterTrotzBachelor 0 4 = false ∧
    doktoratTrotzAbschluss 24 3 2 = true ∧ doktoratTrotzAbschluss 25 0 0 = false ∧ doktoratTrotzAbschluss 0 4 0 = false ∧ doktoratTrotzAbschluss 0 0 3 = false := by
  decide

theorem vorstudium_abschnitt :
    vorstudiumAbschnittErlaubt false false = true ∧ vorstudiumAbschnittErlaubt true false = false ∧ vorstudiumAbschnittErlaubt true true = true := by decide

theorem zuverdienst_aliquot : zuverdienstgrenze2026 12 = 17677 ∧ zuverdienstgrenze2026 6 = 8838 ∧ zuverdienstgrenze2026 24 = 17677 := by decide

end AustrianLawLean.StudFG.Antrag
