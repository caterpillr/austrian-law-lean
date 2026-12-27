import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Hochschulgesetz 2005: Studienbeitrag, Erlass und Erstattung (§§ 69 bis 71 HG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 69 (`NOR40261661`, in Kraft seit 1. 10. 2024), § 70 (`NOR40237326`), § 71 (`NOR40232450`),
§ 80 (`NOR40282034`).

Zitate:
* **§ 69 Abs 1 HG (Auszug):** „haben, wenn sie die vorgesehene Studienzeit“ und „um mehr als zwei Semester
  überschreiten, einen Studienbeitrag von 363,36 Euro für jedes Semester zu entrichten.“
* **§ 69 Abs 1 Z 1 bis 3 HG (Auszug):** „wobei 30 ECTS-Anrechnungspunkte einem Semester entsprechen“, für
  Erweiterungsstudien gemäß § 38b „gegebenenfalls auf ganze Semester aufzurunden ist“ und für Erweiterungsstudien
  gemäß § 38c „acht Semester und für das Erweiterungsstudium zur Erweiterung des Masterstudiums vier Semester
  beträgt“.
* **§ 69 Abs 2 HG:** „Ordentliche Studierende aus Drittstaaten, die nicht unter Abs. 1 fallen und die über eine
  Aufenthaltsberechtigung für Studierende gemäß § 64 NAG verfügen, haben einen Studienbeitrag von 726,72 Euro für
  jedes Semester zu entrichten.“
* **§ 69 Abs 3 HG:** „Außerordentliche Studierende, die ausschließlich zum Besuch einzelner Lehrveranstaltungen aus
  wissenschaftlichen Fächern zugelassen sind, haben unabhängig von ihrer Staatsangehörigkeit einen Studienbeitrag von
  363,36 Euro für jedes Semester zu entrichten.“
* **§ 69 Abs 4 Satz 1 HG:** „Studierende, die zu mehreren Studien, auch an mehreren Pädagogischen Hochschulen und
  Universitäten, zugelassen sind, haben den Studienbeitrag nur einmal zu entrichten.“
* **§ 70 HG:** „Die Teilnahme an Hochschullehrgängen gemäß § 39 Abs. 1 bis 3a, die im öffentlich-rechtlichen
  Bildungsauftrag der Pädagogischen Hochschule durchgeführt werden, ist für die Teilnehmerinnen und Teilnehmer frei
  von Lehrgangsbeiträgen.“
* **§ 71 Abs 1 HG (Auszug):** „Der Studienbeitrag ist insbesondere zu erlassen“, Z 6: „für Semester, in denen sie
  nachweislich mehr als zwei Monate durch Krankheit oder Schwangerschaft bzw. durch Kinderbetreuungspflichten von
  Kindern bis zum 7. Geburtstag oder einem allfälligen späteren Schuleintritt oder durch andere gleichartige
  Betreuungspflichten am Studium gehindert waren“; Z 7: „wenn eine Behinderung nach bundesgesetzlichen Vorschriften
  mit mindestens 50% festgestellt ist“; Z 8: „wenn sie im vergangenen Semester Studienbeihilfe gemäß dem
  Studienförderungsgesetz 1992, BGBl. Nr. 305/1992, bezogen haben oder im laufenden Semester beziehen“.
* **§ 71 Abs 3 HG:** „Studierende, denen gemäß Abs. 1 Z 1 und 2 der Studienbeitrag erlassen wurde und die in diesem
  Semester keine Studien oder Praxiszeiten im Sinne dieser Bestimmungen im Ausland absolviert haben, haben den
  Studienbeitrag nachträglich zu entrichten.“
* **§ 71 Abs 4 Satz 1 HG (Auszug):** „haben sie unbeschadet strafrechtlicher Verantwortlichkeit den doppelten
  Studienbeitrag zu entrichten.“
* **§ 71 Abs 5 HG:** „Studierende, die beurlaubt sind, haben keinen Studienbeitrag zu entrichten. Studierenden, die
  auf Grund eines unvorhergesehenen und unabwendbaren Eintritts eines Beurlaubungsgrundes während des Semesters
  beurlaubt wurden, ist auf Antrag ein bereits bezahlter Studienbeitrag rückzuerstatten, sofern der Zeitraum der
  Beurlaubung mehr als die Hälfte des betreffenden Semesters umfasst, wobei die lehrveranstaltungsfreie Zeit nicht zu
  berücksichtigen ist.“
* **§ 71 Abs 6 HG (Auszug):** „Über die Befreiung hat das Rektorat binnen vier Wochen ab Antragstellung zu
  entscheiden. Auf die Befreiung besteht kein Rechtsanspruch.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 80 Abs 20 Z 2 HG setzt § 69 Abs 1 und § 71 Abs 5 und 5a der Fassung BGBl. I Nr. 93/2021 mit 1. Oktober 2021 in
Kraft; Z 4 verschiebt die Anwendung der studienrechtlichen Bestimmungen auf das Studienjahr 2022/23. Ob die
Beitragsregeln studienrechtliche Bestimmungen in diesem Sinn sind, entscheidet das Modell nicht: Es rechnet Semester ab
dem 1. Oktober 2022 (`neuesRechtAb`) und gibt für frühere `none`. Die frühere Fassung von § 69 Abs 1 (`NOR40224763`, bis
30. 9. 2021) erhöhte den Beitrag in der Nachfrist um 10 vH. § 69 in der Fassung seit 1. Oktober 2024 (BGBl. I
Nr. 50/2024) nennt die Erweiterungsstudien nach § 38d nicht mehr; das Modell wendet diese Fassung auch auf Semester
2022 bis 2024 an.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, Rechtssätze): „HG §69“ und „HG §71“ bei VwGH, VfGH und BVwG
0 Treffer.

## Lesarten

* **„Mehr als zwei Semester überschreiten“:** Ein Beitrag fällt im Studiensemester `n` an, wenn `n` größer als die
  vorgesehene Studienzeit plus zwei ist. Welche Semester als Studiensemester zählen (etwa beurlaubte), sagt § 69 Abs 1
  nicht; die Nummer ist Eingabe.
* **ECTS:** Bei Bachelor- und Masterstudien, deren Umfang kein Vielfaches von 30 ist, sagt der Text nicht, ob aufgerundet
  wird: `none`. Nur für Erweiterungsstudien nach § 38b wird aufgerundet.
* **Mehrere Studien (§ 69 Abs 4):** Ob ein Beitrag anfällt, wenn nur eines der Studien die Studienzeit überschreitet,
  sagt der Satz nicht (`beitragMehrereStudien` gibt `none`).
* **Ordentliche Studierende:** `studienbeitrag` setzt für die Kreise des Abs 1 und 2 voraus, dass die Person
  ordentliche Studierende ist.
* **Ein Hinderungszeitraum (Z 6):** `Hinderung` ist ein zusammenhängender Zeitraum; ob mehrere Zeiträume zusammenzählen,
  sagt der Text nicht.
* **„Mehr als zwei Monate“:** Der Hinderungszeitraum `beginn` bis `ende` (beide Tage mitgezählt) ist länger als zwei
  Monate, wenn `ende` frühestens auf dem Tag liegt, der zwei Monate nach dem Beginn folgt (`Datum.plusMonate`).
  Gibt es diesen Tag nicht (Beginn 31. Juli), sind die zwei Monate mit dem Monatsletzten (30. September) gerade voll.
* **„Insbesondere“:** Die Liste der Erlassgründe ist nicht abschließend; ohne genannten Grund steht `offen`, nicht
  `nein`.
* **Befreiungsantrag (Abs 6):** Die vier Wochen ab Antragstellung werden ohne Verschiebung als Lesart gerechnet; an
  einem freien Endtag steht `offen`.

## Befunde

* **Wer die Studienzeit nur um zwei Semester überschreitet, zahlt nichts (`grenze_zwei_semester`).**
* **Die Drittstaatsangehörigen mit Aufenthaltsberechtigung für Studierende zahlen ab dem ersten Semester den doppelten
  Betrag (`drittstaat_ab_erstem_semester`).** Erlass (§ 71 Abs 1) und Beurlaubung (§ 71 Abs 5) bleiben möglich.

## Nicht modelliert

* Wer im Einzelnen zu den Personengruppen nach der Personengruppenverordnung gehört (Eingabe `Gruppe`).
* § 69 Abs 4 Satz 2 und Abs 5 (Einhebung, Aufteilung zwischen den Einrichtungen), Abs 6 (Studienbeitragsverordnung).
* § 71 Abs 1 Z 4 und 5 im Einzelnen (Abkommen und Staatenliste): Eingaben. § 71 Abs 2 (Antragsverfahren), Abs 5a
  (Rückerstattung nach der Vereinbarung über die Studienleistung).
* Der Studierendenbeitrag nach dem HSG 2014.
* Erweiterungsstudien nach § 38d (bis 30. September 2024 in § 69 Abs 1 Z 4 genannt): Für solche gibt es keine Studienart.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 71 HG | `grenze_zwei_semester`, `mehrfach_nur_einmal`, `studienbeihilfe_genuegt`, `z6_z7_nur_abs1`

namespace AustrianLawLean.HG.Beitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erstes Semester, für das das Modell rechnet (Studienjahr 2022/23, § 80 Abs 20 Z 4 HG). -/
def neuesRechtAb : Datum := ⟨2022, 10, 1⟩

/-- Die Personenkreise des § 69. -/
inductive Gruppe where
  /-- EU- oder EWR-Staatsangehörige (Abs 1). -/
  | euEwr
  /-- Personen, denen Österreich auf Grund eines völkerrechtlichen Vertrages dieselben Rechte für den Berufszugang
      gewähren muss (Abs 1). -/
  | voelkerrechtGleich
  /-- Personengruppen nach der Personengruppenverordnung (Abs 1). -/
  | personengruppe
  /-- Drittstaatsangehörige mit einer anderen Aufenthaltsberechtigung als der für Studierende (Abs 1). -/
  | drittstaatAndererTitel
  /-- Drittstaatsangehörige, die nicht unter Abs 1 fallen, mit Aufenthaltsberechtigung für Studierende nach § 64 NAG
      (Abs 2). -/
  | drittstaatStudierendenTitel
  /-- Außerordentliche Studierende, nur zum Besuch einzelner wissenschaftlicher Lehrveranstaltungen (Abs 3). -/
  | einzelneLehrveranstaltungen
  deriving DecidableEq

/-- Fällt die Person unter § 69 Abs 1? -/
def Gruppe.abs1 : Gruppe → Bool
  | .euEwr | .voelkerrechtGleich | .personengruppe | .drittstaatAndererTitel => true
  | .drittstaatStudierendenTitel | .einzelneLehrveranstaltungen => false

/-- Die Studienarten des § 69 Abs 1 mit ihrer vorgesehenen Studienzeit. -/
inductive Studium where
  /-- Bachelor- oder Masterstudium mit dem Umfang in ECTS-Punkten (Z 1). -/
  | bachelorMaster (ects : Nat)
  /-- Erweiterungsstudium nach § 38b mit dem Umfang in ECTS-Punkten (Z 2). -/
  | erweiterung38b (ects : Nat)
  /-- Erweiterungsstudium nach § 38c zum Bachelorstudium (Z 3). -/
  | erweiterungBachelor38c
  /-- Erweiterungsstudium nach § 38c zum Masterstudium (Z 3). -/
  | erweiterungMaster38c

/-- § 69 Abs 1 Z 1 bis 3 HG: vorgesehene Studienzeit in Semestern; `none` bei Bachelor- und Masterstudien, deren
    ECTS-Zahl kein Vielfaches von 30 ist. -/
def vorgeseheneSemester : Studium → Option Nat
  | .bachelorMaster e => if e % 30 = 0 then some (e / 30) else none
  | .erweiterung38b e => some ((e + 29) / 30)
  | .erweiterungBachelor38c => some 8
  | .erweiterungMaster38c => some 4

example : vorgeseheneSemester (.bachelorMaster 180) = some 6 ∧ vorgeseheneSemester (.bachelorMaster 210) = some 7 ∧
    vorgeseheneSemester (.bachelorMaster 100) = none ∧ vorgeseheneSemester (.erweiterung38b 61) = some 3 ∧
    vorgeseheneSemester (.erweiterung38b 60) = some 2 ∧ vorgeseheneSemester .erweiterungBachelor38c = some 8 ∧
    vorgeseheneSemester .erweiterungMaster38c = some 4 := by decide

/-- § 69 Abs 1 und 3 HG: Studienbeitrag je Semester in Cent. -/
def beitragCent : Nat := 36336

/-- § 69 Abs 2 HG: Studienbeitrag je Semester in Cent für Studierende mit Aufenthaltsberechtigung nach § 64 NAG. -/
def beitragDrittstaatCent : Nat := 72672

/-- § 69 Abs 1 bis 3 HG: Studienbeitrag in Cent für das Studiensemester `n` (1 = erstes Semester) im Studium `s`,
    für ein Semester, das am Tag `stichtag` beginnt. `none` für Semester vor dem 1. Oktober 2022 und dort, wo die
    vorgesehene Studienzeit nicht bestimmt ist. -/
def studienbeitrag (stichtag : Datum) (g : Gruppe) (s : Studium) (n : Nat) : Option Nat :=
  if Datum.lt stichtag neuesRechtAb then none
  else match g with
    | .drittstaatStudierendenTitel => some beitragDrittstaatCent
    | .einzelneLehrveranstaltungen => some beitragCent
    | _ => (vorgeseheneSemester s).map (fun z => if z + 2 < n then beitragCent else 0)

/-- **Befund:** Für die Personenkreise des Abs 1 fällt bis einschließlich zwei Semester über der vorgesehenen
    Studienzeit kein Beitrag an, ab dem dritten Semester darüber schon. -/
theorem grenze_zwei_semester (d : Datum) (g : Gruppe) (s : Studium) (z : Nat) (hd : Datum.lt d neuesRechtAb = false)
    (hg : g.abs1 = true) (hz : vorgeseheneSemester s = some z) :
    studienbeitrag d g s (z + 2) = some 0 ∧ studienbeitrag d g s (z + 3) = some beitragCent := by
  unfold studienbeitrag
  rw [hd]
  cases g <;> simp [Gruppe.abs1] at hg <;> simp [hz]

example : studienbeitrag ⟨2026, 10, 1⟩ .euEwr (.bachelorMaster 180) 8 = some 0 ∧
    studienbeitrag ⟨2026, 10, 1⟩ .euEwr (.bachelorMaster 180) 9 = some 36336 ∧
    studienbeitrag ⟨2022, 9, 30⟩ .euEwr (.bachelorMaster 180) 9 = none ∧
    studienbeitrag ⟨2022, 10, 1⟩ .personengruppe (.bachelorMaster 100) 9 = none := by decide

/-- **Befund:** Studierende nach Abs 2 zahlen in jedem Studiensemester, auch im ersten, den doppelten Betrag. -/
theorem drittstaat_ab_erstem_semester (d : Datum) (s : Studium) (n : Nat) (hd : Datum.lt d neuesRechtAb = false) :
    studienbeitrag d .drittstaatStudierendenTitel s n = some (2 * beitragCent) := by
  unfold studienbeitrag
  rw [hd]
  rfl

/-- § 69 Abs 4 Satz 1 HG: Wer zu mehreren Studien zugelassen ist, zahlt den Beitrag nur einmal. `beitraege` sind die
    Beträge, die je Studium für sich anfielen. Sind sie alle gleich, ist es dieser Betrag; sonst (etwa ein Studium
    innerhalb, eines außerhalb der Studienzeit) sagt der Satz nicht, ob und was zu zahlen ist (`none`). -/
def beitragMehrereStudien : List Nat → Option Nat
  | [] => none
  | a :: t => if t.all (fun x => x == a) then some a else none

/-- **Befund:** Fällt für jedes von mehreren Studien derselbe Betrag an, ist er genau einmal zu zahlen. -/
theorem mehrfach_nur_einmal (l : List Nat) (b : Nat) (h : ∀ x ∈ l, x = b) (hl : l ≠ []) :
    beitragMehrereStudien l = some b := by
  cases l with
  | nil => exact absurd rfl hl
  | cons a t =>
    have ha : a = b := h a List.mem_cons_self
    have ht : t.all (fun x => x == a) = true := by
      rw [List.all_eq_true]
      intro x hx
      rw [ha, h x (List.mem_cons_of_mem _ hx)]
      exact beq_self_eq_true b
    subst ha
    simp [beitragMehrereStudien, ht]

example : beitragMehrereStudien [36336, 36336, 36336] = some 36336 ∧ beitragMehrereStudien [36336, 0] = none ∧
    beitragMehrereStudien [0, 0] = some 0 := by decide

/-! ## § 70: Hochschullehrgänge -/

/-- § 70 HG: Ist die Teilnahme frei von Lehrgangsbeiträgen? `ja` für Hochschullehrgänge nach § 39 Abs 1 bis 3a im
    öffentlich-rechtlichen Bildungsauftrag; für andere sagt § 70 nichts (`offen`). -/
def lehrgangsbeitragFrei (lehrgang39Abs1bis3a oeffentlicherBildungsauftrag : Bool) : Wertung :=
  if lehrgang39Abs1bis3a && oeffentlicherBildungsauftrag then .ja else .offen

example : lehrgangsbeitragFrei true true = .ja ∧ lehrgangsbeitragFrei true false = .offen ∧
    lehrgangsbeitragFrei false true = .offen := by decide

/-! ## § 71 Abs 1: Erlass -/

/-- § 71 Abs 1 Z 6 HG: Ist der Hinderungszeitraum länger als zwei Monate? Annahme: Der Zeitraum liegt in einem
    Semester (Z 6 gilt „für Semester“); ein Zeitraum über die Semestergrenze ist je Semester getrennt einzugeben.
    Fehlt der Tag des Beginns im Endmonat, enden die zwei Monate mit dessen letztem Tag. -/
def mehrAlsZweiMonate (beginn ende : Datum) : Bool :=
  let folgetag := Datum.plusMonate beginn 2
  if folgetag.tag < beginn.tag then Datum.lt folgetag ende else Datum.le folgetag ende

/-- Grund und Zeitraum einer Hinderung (Z 6). -/
structure Hinderung where
  /-- Erster Tag der Hinderung im Semester. -/
  beginn : Datum
  /-- Letzter Tag der Hinderung im Semester. -/
  ende : Datum
  /-- Grund: Krankheit, Schwangerschaft, Betreuung eines Kindes bis zum 7. Geburtstag oder späteren Schuleintritt oder
      eine andere gleichartige Betreuungspflicht. -/
  grundGegeben : Wertung
  /-- Die Hinderung ist nachgewiesen. -/
  nachgewiesen : Wertung

/-- Angaben für den Erlass nach § 71 Abs 1. -/
structure Erlasslage where
  /-- Ordentliche Studierende oder ordentlicher Studierender. -/
  ordentlich : Bool
  /-- Personenkreis nach § 69. -/
  gruppe : Gruppe
  /-- Z 1 oder Z 2: Mobilitätsprogramm oder verpflichtendes Auslandsstudium. -/
  auslandsstudium : Wertung
  /-- Z 4: Partnerschaftsabkommen mit Erlass. -/
  partnerschaft : Wertung
  /-- Z 5: Staatsangehörigkeit eines Staates der Studienbeitragsverordnung. -/
  entwicklungsland : Wertung
  /-- Z 6: Hinderung, oder `none`. -/
  hinderung : Option Hinderung
  /-- Z 7: festgestellter Grad der Behinderung in Prozent, `none`, wenn keine Feststellung. -/
  behinderungProzent : Option Nat
  /-- Z 8: Studienbeihilfe im vergangenen Semester bezogen oder im laufenden. -/
  studienbeihilfe : Bool

/-- § 71 Abs 1 Z 6 HG: nur für Studierende, die die Voraussetzungen des § 69 Abs 1 erfüllen. -/
def erlassZ6 (l : Erlasslage) : Wertung :=
  match l.hinderung with
  | none => .nein
  | some h =>
    if l.gruppe.abs1 && mehrAlsZweiMonate h.beginn h.ende then h.grundGegeben.und h.nachgewiesen else .nein

/-- § 71 Abs 1 Z 7 HG: mindestens 50 % festgestellte Behinderung, nur für den Personenkreis des § 69 Abs 1. -/
def erlassZ7 (l : Erlasslage) : Wertung :=
  .ofBool (l.gruppe.abs1 && match l.behinderungProzent with
    | some p => decide (50 ≤ p)
    | none => false)

/-- § 71 Abs 1 HG: Ist der Beitrag zu erlassen? `ja` bei einem genannten Grund (Z 1, 2, 4 bis 8); sonst `offen`,
    weil die Liste mit „insbesondere“ nicht abschließend ist. Nicht ordentliche Studierende erfasst Abs 1 nicht
    (`offen`). -/
def zuErlassen (l : Erlasslage) : Wertung :=
  if !l.ordentlich then .offen
  else
    let genannt := l.auslandsstudium.oder <| l.partnerschaft.oder <| l.entwicklungsland.oder <|
      (erlassZ6 l).oder <| (erlassZ7 l).oder (.ofBool l.studienbeihilfe)
    if genannt = .ja then .ja else .offen

/-- **Satz (Allaussage):** Studienbeihilfe genügt, was immer sonst gilt. -/
theorem studienbeihilfe_genuegt (l : Erlasslage) (ho : l.ordentlich = true) (hs : l.studienbeihilfe = true) :
    zuErlassen l = .ja := by
  have : ∀ w : Wertung, w.oder .ja = .ja := by intro w; cases w <;> rfl
  simp [zuErlassen, ho, hs, Wertung.ofBool, this]

/-- **Satz (Allaussage):** Wer nicht unter § 69 Abs 1 fällt, kann sich auf Z 6 und Z 7 nicht berufen. -/
theorem z6_z7_nur_abs1 (l : Erlasslage) (h : l.gruppe.abs1 = false) : erlassZ6 l = .nein ∧ erlassZ7 l = .nein := by
  unfold erlassZ6 erlassZ7
  cases l.hinderung <;> simp [h, Wertung.ofBool]

/-- Beispiele: genau zwei Monate (1. März bis 30. April) sind nicht „mehr“, bis 1. Mai schon; 50 % Behinderung genügt,
    49 % nicht; Studienbeihilfe genügt; ohne Grund `offen`. -/
theorem beispiel_erlass :
    mehrAlsZweiMonate ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = false ∧ mehrAlsZweiMonate ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    mehrAlsZweiMonate ⟨2027, 7, 31⟩ ⟨2027, 9, 30⟩ = false ∧ mehrAlsZweiMonate ⟨2027, 7, 30⟩ ⟨2027, 9, 30⟩ = true ∧
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein, none, some 50, false⟩ = .ja ∧
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein, none, some 49, false⟩ = .offen ∧
    zuErlassen ⟨true, .drittstaatStudierendenTitel, .nein, .nein, .nein, none, some 80, false⟩ = .offen ∧
    zuErlassen ⟨true, .drittstaatStudierendenTitel, .nein, .nein, .nein, none, none, true⟩ = .ja ∧
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein,
      some ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩, .ja, .ja⟩, none, false⟩ = .ja ∧
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein,
      some ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 30⟩, .ja, .ja⟩, none, false⟩ = .offen ∧
    zuErlassen ⟨false, .euEwr, .ja, .nein, .nein, none, none, false⟩ = .offen := by decide +kernel

/-! ## § 71 Abs 3 und 4: Nachzahlung und doppelter Beitrag -/

/-- § 71 Abs 3 HG: nachträglich zu entrichten ist der erlassene Beitrag, wenn er wegen eines Auslandsstudiums (Z 1
    oder 2) erlassen wurde und im Semester keine Studien oder Praxiszeiten im Ausland absolviert wurden. -/
def nachzuzahlen (erlassenWegenAusland imAuslandStudiert : Bool) : Bool := erlassenWegenAusland && !imAuslandStudiert

/-- § 71 Abs 4 HG: Wurde der Erlass durch unvollständige oder unwahre Angaben schuldhaft veranlasst oder erschlichen,
    ist der doppelte Studienbeitrag zu entrichten (Betrag in Cent). Sonst sagt Abs 4 nichts (`none`). -/
def nachforderungCent (beitrag : Nat) (schuldhaftVeranlasst : Wertung) : Option Nat :=
  match schuldhaftVeranlasst with
  | .ja => some (2 * beitrag)
  | .nein => none
  | .offen => none

example : nachzuzahlen true false = true ∧ nachzuzahlen true true = false ∧ nachzuzahlen false false = false ∧
    nachforderungCent beitragCent .ja = some 72672 ∧ nachforderungCent beitragCent .nein = none ∧
    nachforderungCent beitragCent .offen = none := by decide

/-! ## § 71 Abs 5 und 6: Beurlaubung und Befreiung -/

/-- § 71 Abs 5 Satz 1 HG: Beurlaubte zahlen keinen Studienbeitrag. `beitrag` ist, was sonst anfiele. -/
def mitBeurlaubung (beitrag : Nat) (beurlaubt : Bool) : Nat := if beurlaubt then 0 else beitrag

/-- Wer beurlaubt ist, zahlt nichts (ausgewiesen: entfaltet nur `mitBeurlaubung`). -/
theorem beurlaubt_kein_beitrag (b : Nat) : mitBeurlaubung b true = 0 := rfl

/-- § 71 Abs 5 Satz 2 HG: Ist ein bereits bezahlter Beitrag auf Antrag rückzuerstatten? Beurlaubung während des
    Semesters wegen unvorhergesehenen und unabwendbaren Grundes, und die beurlaubten Vorlesungstage sind mehr als
    die Hälfte der Vorlesungstage des Semesters (die lehrveranstaltungsfreie Zeit zählt nicht). `none` vor dem
    Studienjahr 2022/23 (keine Regel im Modell, siehe Kopf). `some false` heißt nur: nicht nach Abs 5 (Abs 5a ist nicht
    modelliert). -/
def rueckerstattung (stichtag : Datum) (unvorhergesehenUnabwendbar waehrendSemester antrag bezahlt : Bool)
    (tageBeurlaubt tageVorlesung : Nat) : Option Bool :=
  if Datum.lt stichtag neuesRechtAb then none
  else some (unvorhergesehenUnabwendbar && waehrendSemester && antrag && bezahlt && decide (tageVorlesung < 2 * tageBeurlaubt))

/-- **Grenzfall:** genau die Hälfte genügt nicht. -/
example : rueckerstattung ⟨2027, 3, 1⟩ true true true true 50 100 = some false ∧
    rueckerstattung ⟨2027, 3, 1⟩ true true true true 51 100 = some true ∧
    rueckerstattung ⟨2027, 3, 1⟩ false true true true 80 100 = some false ∧
    rueckerstattung ⟨2027, 3, 1⟩ true false true true 80 100 = some false ∧
    rueckerstattung ⟨2027, 3, 1⟩ true true false true 80 100 = some false ∧
    rueckerstattung ⟨2027, 3, 1⟩ true true true false 80 100 = some false ∧
    rueckerstattung ⟨2022, 9, 30⟩ true true true true 80 100 = none := by decide

/-- § 71 Abs 6 Satz 3 HG: Ist die am Tag `entschieden` getroffene Entscheidung über die Befreiung innerhalb der
    vier Wochen ab dem Antrag? Bis zum 28. Tag `ja`; an einem freien Endtag bis zum nächsten Werktag `offen`, danach
    `nein`. -/
def befreiungFristgerecht (antrag entschieden : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage antrag 28) entschieden

example : befreiungFristgerecht ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = .ja ∧ befreiungFristgerecht ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = .nein ∧
    befreiungFristgerecht ⟨2027, 1, 9⟩ ⟨2027, 2, 8⟩ = .offen := by decide +kernel

end AustrianLawLean.HG.Beitrag
