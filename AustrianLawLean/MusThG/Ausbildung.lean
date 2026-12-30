import AustrianLawLean.Grundlagen.Datum

/-!
# Ausbildungsumfang der Musiktherapie (§§ 9 und 10 Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`:
§ 9 (`NOR40099592`), § 10 (`NOR40099593`), beide in Kraft seit 1. 7. 2009; das RIS führt keine andere Fassung.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 9 Abs 1:** „Wer die mitverantwortliche Berufsausübung der Musiktherapie beabsichtigt, hat nach Erlangung der Universitätsreife
  als Ausbildung“
* **§ 9 Abs 3:** „Im Rahmen der Ausbildung sind jedenfalls 1. Selbsterfahrung im Umfang von zumindest 200 Einheiten,“
* **§ 10 Abs 3:** „Im Rahmen der Ausbildung gemäß Abs. 1 Z 1 und 2 sind jedenfalls“, darunter „von zumindest 60 Einheiten sowie“ und
  „Fragen der Ethik im Umfang von zumindest 60 Einheiten“
* **§ 10 Abs 4:** „Im Rahmen der Ausbildung gemäß Abs. 1 Z 3 und 4 sind jedenfalls“, darunter „Fragen der Ethik im Umfang von
  zumindest 30 Einheiten“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Beide Bestimmungen gelten seit 1. 7. 2009 unverändert; für Abschlüsse davor gibt `AustrianLawLean.MusThG.Ausbildung.stufe` ‚nicht geregelt‘. Die Frage, welche Ausbildung vor diesem Tag genügte, beantworten die
Übergangsbestimmungen (§§ 36 und 37), nicht dieses Modul.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz.

## Lesarten

* **Mindestumfang, nicht Eignung:** „jedenfalls … zumindest“ nennt Untergrenzen. Ein Curriculum, das sie erreicht, erfüllt damit
  noch nicht die Anforderungen des § 9 Abs 2 bzw. § 10 Abs 2 an die Inhalte.
* **Wege nach § 10 Abs 1 Z 3 und 4:** Das Masterstudium setzt voraus, dass die Ausbildungsvoraussetzungen für die mitverantwortliche
  Berufsausübung erfüllt sind (Eingabe).

## Befunde

* **Der Masterweg bringt in Summe mindestens den Umfang des Diplomwegs (`masterweg_erreicht_diplomumfang`):** Wer die Mindestumfänge
  des § 9 Abs 3 und des § 10 Abs 4 zusammen hat, hat mindestens 200 Einheiten Selbsterfahrung und je 60 Einheiten Rahmenbedingungen
  und Ethik, also die Zahlen des § 10 Abs 3.

## Nicht modelliert

* @nicht-modelliert 20005868/p9/abs2: Ausbildungsinhalte der mitverantwortlichen Ausbildung (Beschreibung, keine Zahl).
* @nicht-modelliert 20005868/p10/abs2: Ausbildungsinhalte der eigenverantwortlichen Ausbildung (Beschreibung, keine Zahl).
* @nicht-modelliert 20005868/p11: Verordnungsermächtigung zu Kompetenzen und Mindestanforderungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9 und 10 Musiktherapiegesetz | `masterweg_erreicht_diplomumfang`

open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MusThG.Ausbildung

/-- Inkrafttreten des Gesetzes (§ 39 Abs 1). -/
def inkrafttreten : Datum := ⟨2009, 7, 1⟩

/-- Die Einheiten, für die das Gesetz Mindestzahlen nennt. -/
structure Einheiten where
  /-- Selbsterfahrung. -/
  selbsterfahrung : Nat
  /-- Rahmenbedingungen für die Berufsausübung. -/
  rahmenbedingungen : Nat
  /-- Fragen der Ethik. -/
  ethik : Nat

/-- Zusammenzählen zweier Ausbildungsteile. -/
def Einheiten.plus (a b : Einheiten) : Einheiten :=
  ⟨a.selbsterfahrung + b.selbsterfahrung, a.rahmenbedingungen + b.rahmenbedingungen, a.ethik + b.ethik⟩

/-- Ob jede Zahl der zweiten Angabe erreicht ist. -/
def Einheiten.erreicht (a mindest : Einheiten) : Bool :=
  mindest.selbsterfahrung ≤ a.selbsterfahrung && mindest.rahmenbedingungen ≤ a.rahmenbedingungen && mindest.ethik ≤ a.ethik

/-- @key 20005868/p9/abs3

§ 9 Abs 3: Mindestumfänge der Ausbildung für die mitverantwortliche Berufsausübung. -/
def mindestMitverantwortlich : Einheiten := ⟨200, 30, 30⟩

/-- @key 20005868/p10/abs3

§ 10 Abs 3: Mindestumfänge des Diplomstudiums und des Fachhochschul-Diplomstudiengangs. -/
def mindestDiplom : Einheiten := ⟨200, 60, 60⟩

/-- @key 20005868/p10/abs4

§ 10 Abs 4: Mindestumfänge des Masterstudiums und des Fachhochschul-Masterstudiengangs; Selbsterfahrung nennt der Absatz nicht. -/
def mindestMaster : Einheiten := ⟨0, 30, 30⟩

example : (⟨200, 30, 30⟩ : Einheiten).erreicht mindestMitverantwortlich = true ∧
    (⟨199, 30, 30⟩ : Einheiten).erreicht mindestMitverantwortlich = false ∧
    (⟨200, 29, 30⟩ : Einheiten).erreicht mindestMitverantwortlich = false ∧
    (⟨200, 30, 29⟩ : Einheiten).erreicht mindestMitverantwortlich = false := by decide

example : (⟨200, 60, 60⟩ : Einheiten).erreicht mindestDiplom = true ∧ (⟨200, 59, 60⟩ : Einheiten).erreicht mindestDiplom = false ∧
    (⟨200, 60, 59⟩ : Einheiten).erreicht mindestDiplom = false ∧ (⟨0, 30, 30⟩ : Einheiten).erreicht mindestMaster = true ∧
    (⟨0, 29, 30⟩ : Einheiten).erreicht mindestMaster = false := by decide

/-- § 10 Abs 3 und 4 mit § 9 Abs 3: Bachelor nach § 9 und Master nach § 10 Abs 1 Z 3 oder 4, beide mit ihren Mindestumfängen,
ergeben zusammen mindestens die Mindestumfänge des Diplomwegs. -/
theorem masterweg_erreicht_diplomumfang (bachelor master : Einheiten) (hb : bachelor.erreicht mindestMitverantwortlich = true)
    (hm : master.erreicht mindestMaster = true) : (bachelor.plus master).erreicht mindestDiplom = true := by
  unfold Einheiten.erreicht mindestMitverantwortlich at hb
  unfold Einheiten.erreicht mindestMaster at hm
  unfold Einheiten.erreicht mindestDiplom Einheiten.plus
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hb hm ⊢
  omega

example : (Einheiten.plus ⟨200, 30, 30⟩ ⟨0, 30, 30⟩).erreicht mindestDiplom = true :=
  masterweg_erreicht_diplomumfang _ _ (by decide) (by decide)

/-- Die Ausbildungswege der §§ 9 und 10 an österreichischen Universitäten und Fachhochschulen. -/
inductive Weg where
  /-- § 9 Abs 1 Z 1: Bachelorstudium an einer Universität. -/
  | bachelorUniversitaet
  /-- § 9 Abs 1 Z 2: Fachhochschul-Bachelorstudiengang. -/
  | bachelorFachhochschule
  /-- § 10 Abs 1 Z 1: Diplomstudium an einer Universität. -/
  | diplomUniversitaet
  /-- § 10 Abs 1 Z 2: Fachhochschul-Diplomstudiengang. -/
  | diplomFachhochschule
  /-- § 10 Abs 1 Z 3: Masterstudium an einer Universität. -/
  | masterUniversitaet
  /-- § 10 Abs 1 Z 4: Fachhochschul-Masterstudiengang. -/
  | masterFachhochschule

/-- Wofür eine Ausbildung nach §§ 9 und 10 bestimmt ist. -/
inductive Stufe where
  /-- Ausbildung für die mitverantwortliche Berufsausübung (§ 9). -/
  | mitverantwortlich
  /-- Ausbildung für die eigenverantwortliche Berufsausübung (§ 10). -/
  | eigenverantwortlich
  /-- Keine Ausbildung im Sinne der §§ 9 und 10. -/
  | keine
  /-- Abschluss vor dem 1. 7. 2009: nach den §§ 9 und 10 nicht zu beurteilen (§§ 36 und 37). -/
  | nichtGeregelt
  deriving DecidableEq

/-- @key 20005868/p9/abs1
@key 20005868/p10/abs1

§§ 9 Abs 1 und 10 Abs 1: die Stufe einer Ausbildung. Ohne Universitätsreife, ohne erfolgreichen Abschluss und bei einem Master ohne
die Voraussetzungen der mitverantwortlichen Ausbildung ist es keine Ausbildung nach diesen Bestimmungen. Gleichzuhaltende
Ausbildungsnachweise (§ 12 Abs 3 Z 2) sind nicht erfasst. `stichtag` ist der Tag des Abschlusses. -/
def stufe (stichtag : Datum) (w : Weg) (universitaetsreife voraussetzungenMitverantwortlich erfolgreich : Bool) : Stufe :=
  if !Datum.le inkrafttreten stichtag then .nichtGeregelt
  else if !universitaetsreife || !erfolgreich then .keine
  else match w with
    | .bachelorUniversitaet | .bachelorFachhochschule => .mitverantwortlich
    | .diplomUniversitaet | .diplomFachhochschule => .eigenverantwortlich
    | .masterUniversitaet | .masterFachhochschule => if voraussetzungenMitverantwortlich then .eigenverantwortlich else .keine

/-- Muster-Abschlusstag. -/
def musterAbschluss : Datum := ⟨2026, 7, 1⟩

example : stufe musterAbschluss .bachelorUniversitaet true false true = .mitverantwortlich ∧
    stufe musterAbschluss .bachelorFachhochschule true false true = .mitverantwortlich ∧
    stufe musterAbschluss .diplomUniversitaet true false true = .eigenverantwortlich ∧
    stufe musterAbschluss .diplomFachhochschule true false true = .eigenverantwortlich ∧
    stufe musterAbschluss .masterUniversitaet true true true = .eigenverantwortlich ∧
    stufe musterAbschluss .masterFachhochschule true true true = .eigenverantwortlich ∧
    stufe musterAbschluss .masterUniversitaet true false true = .keine ∧
    stufe musterAbschluss .masterFachhochschule true false true = .keine ∧
    stufe musterAbschluss .diplomUniversitaet false false true = .keine ∧
    stufe musterAbschluss .diplomUniversitaet true false false = .keine := by decide
example : stufe ⟨2009, 6, 30⟩ .diplomUniversitaet true false true = .nichtGeregelt ∧
    stufe ⟨2009, 7, 1⟩ .diplomUniversitaet true false true = .eigenverantwortlich := by decide

/-- Ein Bachelor nach § 9 allein ist nie die Ausbildung für die eigenverantwortliche Berufsausübung (§ 10 Abs 1). -/
theorem bachelor_nie_eigenverantwortlich (d : Datum) (r v e : Bool) :
    stufe d .bachelorUniversitaet r v e ≠ .eigenverantwortlich ∧ stufe d .bachelorFachhochschule r v e ≠ .eigenverantwortlich := by
  unfold stufe
  cases Datum.le inkrafttreten d <;> cases r <;> cases v <;> cases e <;> decide

example : stufe musterAbschluss .bachelorFachhochschule true true true ≠ .eigenverantwortlich :=
  (bachelor_nie_eigenverantwortlich _ true true true).2

end AustrianLawLean.MusThG.Ausbildung
