import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.HG.Beurlaubung

/-!
# Hochschulgesetz 2005: Studienbeitrag, Erlass und Erstattung (§§ 69 bis 71 HG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 69 (`NOR40261661`, in Kraft seit 1. 10. 2024), § 70 (`NOR40237326`), § 71 (`NOR40232450`),
§ 80 (`NOR40282034`).

Studienbeitragsverordnung: Fassung: RIS, § 4 (`NOR40246755`, Gesetzesnummer `20010724`, BGBl. II Nr. 218/2019, in Kraft seit
1. 10. 2022), abgerufen am 28. Dezember 2026.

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

* **§ 4 Abs 4 Z 1 Studienbeitragsverordnung (Auszug):** „für längstens zwei aufeinander folgende Semester“.
* **§ 4 Abs 5 Studienbeitragsverordnung:** „Der Antrag auf Erlass des Studienbeitrages ist bis längstens 30. September
  bzw. 28. oder 29. Februar (letzter Tag vor Beginn des betreffenden Semesters) zu stellen, sofern von der jeweiligen
  Universität oder Pädagogischen Hochschule keine abweichende Regelung getroffen wird. Werden die Nachweise für den
  Erlass des Studienbeitrages nicht fristgerecht erbracht, so ist der Studienbeitrag zu entrichten.“
* **§ 4 Abs 7 Satz 1 Studienbeitragsverordnung:** „Wenn die Nachweise für den Erlass nicht fristgerecht erbracht werden
  können, kann ein Antrag auf Rückerstattung des Studienbeitrages für das Wintersemester bis 28. oder 29. Februar, ein
  Antrag auf Rückerstattung des Studienbeitrages für das Sommersemester bis 30. September gestellt werden.“
* **§ 4 Abs 8 Studienbeitragsverordnung (Auszug):** „Für eine solche Rückerstattung hat daher eine Beurlaubung im
  Wintersemester bis spätestens 30. November und im Sommersemester bis spätestens 30. April zu erfolgen.“ und „Ein
  solcher Antrag auf Rückerstattung des Studienbeitrages ist für das Wintersemester bis 28. oder 29. Februar, ein
  Antrag auf Rückerstattung des Studienbeitrages für das Sommersemester ist bis 30. September zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 80 Abs 20 Z 2 HG setzt § 69 Abs 1 und § 71 Abs 5 und 5a der Fassung BGBl. I Nr. 93/2021 mit 1. Oktober 2021 in
Kraft; Z 4 verschiebt die Anwendung der studienrechtlichen Bestimmungen auf das Studienjahr 2022/23. Ob die
Beitragsregeln studienrechtliche Bestimmungen in diesem Sinn sind, entscheidet das Modell nicht: Es rechnet Semester ab
dem 1. Oktober 2022 (`neuesRechtAb`) und gibt für frühere `none`. Die frühere Fassung von § 69 Abs 1 (`NOR40224763`, bis
30. 9. 2021) erhöhte den Beitrag in der Nachfrist um 10 vH. § 69 in der Fassung seit 1. Oktober 2024 (BGBl. I
Nr. 50/2024) nennt die Erweiterungsstudien nach § 38d nicht mehr; das Modell wendet diese Fassung auch auf Semester
2022 bis 2024 an.

§ 4 Studienbeitragsverordnung in der Fassung `NOR40246755` gilt seit 1. Oktober 2022 (`stubeiAb`); ein Fristende vor
diesem Tag wird nicht gerechnet (`none`).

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
* **Fristen der Studienbeitragsverordnung:** Die Anträge sind Handlungen. Zum Ende an einem freien Tag sagt die
  Verordnung nichts: bis zum genannten Tag `ja`, bis zum nächsten Werktag `offen`, danach `nein` (`bisStichtag`).
  Ebenso der Tag, bis zu dem nach Abs 8 die Beurlaubung erfolgen muss. Eine abweichende Regelung der Hochschule
  (Abs 5) ist Eingabe (`Hochschulregel`); ist nicht bekannt, ob es sie gibt, steht `offen`.
* **Ein Hinderungszeitraum (Z 6):** `Hinderung` ist ein zusammenhängender Zeitraum; ob mehrere Zeiträume zusammenzählen,
  sagt der Text nicht.
* **„Mehr als zwei Monate“:** Der Hinderungszeitraum `beginn` bis `ende` (beide Tage mitgezählt) ist länger als zwei
  Monate, wenn `ende` frühestens auf dem Tag liegt, der zwei Monate nach dem Beginn folgt (`Datum.plusMonate`).
  Gibt es diesen Tag nicht (Beginn 31. Juli, Ende Monat September), ist der Monatsletzte als Ende ein Grenzfall, bei
  dem beide Zählweisen vertretbar sind: `offen`.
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
* § 69 Abs 4 Satz 2 und Abs 5 (Einhebung, Aufteilung zwischen den Einrichtungen), Abs 6 (Ermächtigung zur
  Studienbeitragsverordnung).
* Die Studienbeitragsverordnung außer § 4 Abs 4, 5, 7 und 8 (Nachweise, Aufbewahrung, Verfahren); die abweichenden
  Regeln der Hochschulen im Einzelnen (Eingabe).
* Ob eine Wiedereinsetzung gegen die Versäumung dieser Fristen möglich ist.
* § 71 Abs 1 Z 4 und 5 im Einzelnen (Abkommen und Staatenliste): Eingaben. § 71 Abs 2 (Antragsverfahren), Abs 5a
  (Rückerstattung nach der Vereinbarung über die Studienleistung).
* Der Studierendenbeitrag nach dem HSG 2014.
* Erweiterungsstudien nach § 38d (bis 30. September 2024 in § 69 Abs 1 Z 4 genannt): Für solche gibt es keine Studienart.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 71 HG, § 4 Studienbeitragsverordnung | `grenze_zwei_semester`, `mehrfach_nur_einmal`, `studienbeihilfe_genuegt`, `stubei_fristen`

namespace AustrianLawLean.HG.Beitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HG.Fristen (Semesterart bisStichtag)
open AustrianLawLean.HG.Beurlaubung (semesterEnde)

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
    Fehlt der Tag des Beginns im Endmonat und endet der Zeitraum an dessen letztem Tag, steht `offen`. -/
def mehrAlsZweiMonate (beginn ende : Datum) : Wertung :=
  let folgetag := Datum.plusMonate beginn 2
  if folgetag.tag < beginn.tag then
    if Datum.lt ende folgetag then .nein else if Datum.le ende folgetag then .offen else .ja
  else .ofBool (Datum.le folgetag ende)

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
    if l.gruppe.abs1 then (mehrAlsZweiMonate h.beginn h.ende).und (h.grundGegeben.und h.nachgewiesen) else .nein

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
    mehrAlsZweiMonate ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = .nein ∧ mehrAlsZweiMonate ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = .ja ∧
    mehrAlsZweiMonate ⟨2027, 7, 31⟩ ⟨2027, 9, 29⟩ = .nein ∧ mehrAlsZweiMonate ⟨2027, 7, 31⟩ ⟨2027, 9, 30⟩ = .offen ∧
    mehrAlsZweiMonate ⟨2027, 7, 31⟩ ⟨2027, 10, 1⟩ = .ja ∧ mehrAlsZweiMonate ⟨2027, 7, 30⟩ ⟨2027, 9, 30⟩ = .ja ∧
    mehrAlsZweiMonate ⟨2026, 12, 29⟩ ⟨2027, 2, 28⟩ = .offen ∧ mehrAlsZweiMonate ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    mehrAlsZweiMonate ⟨2027, 8, 1⟩ ⟨2027, 9, 30⟩ = .nein ∧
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

/-- Ergebnis der Prüfung nach § 71 Abs 4. -/
inductive Nachforderung where
  /-- Der doppelte Studienbeitrag ist zu entrichten (Betrag in Cent). -/
  | doppelt (cent : Nat)
  /-- Abs 4 greift nicht; ob sonst etwas zu zahlen ist, ist damit nicht gesagt. -/
  | nichtNachAbs4
  /-- Offen, weil nicht bekannt ist, ob der Erlass schuldhaft veranlasst oder erschlichen wurde. -/
  | offen
  deriving DecidableEq

/-- § 71 Abs 4 HG: Wurde der Erlass durch unvollständige oder unwahre Angaben schuldhaft veranlasst oder erschlichen,
    ist der doppelte Studienbeitrag zu entrichten. -/
def nachforderung (beitrag : Nat) (schuldhaftVeranlasst : Wertung) : Nachforderung :=
  match schuldhaftVeranlasst with
  | .ja => .doppelt (2 * beitrag)
  | .nein => .nichtNachAbs4
  | .offen => .offen

example : nachzuzahlen true false = true ∧ nachzuzahlen true true = false ∧ nachzuzahlen false false = false ∧
    nachforderung beitragCent .ja = .doppelt 72672 ∧ nachforderung beitragCent .nein = .nichtNachAbs4 ∧
    nachforderung beitragCent .offen = .offen := by decide

/-! ## Studienbeitragsverordnung § 4: Fristen und Dauer des Erlasses -/

/-- Geltungsbeginn der Fassung von § 4 Studienbeitragsverordnung (`NOR40246755`). -/
def stubeiAb : Datum := ⟨2022, 10, 1⟩

/-- Die Fristen des § 4 Studienbeitragsverordnung. -/
inductive StubeiFrist where
  /-- Abs 5: Antrag auf Erlass, letzter Tag vor Beginn des Semesters. -/
  | erlassAntrag
  /-- Abs 8 Satz 2: letzter Tag, an dem die Beurlaubung für eine Rückerstattung erfolgen muss. -/
  | beurlaubungBis
  /-- Abs 7 und Abs 8 Satz 3: Antrag auf Rückerstattung. -/
  | rueckerstattungAntrag
  deriving DecidableEq

/-- § 4 Abs 5, 7 und 8 Studienbeitragsverordnung: letzter Tag der Frist für das Semester, das im Kalenderjahr `j`
    beginnt. `none` für Fristenden vor dem 1. Oktober 2022 (frühere Fassung nicht gelesen). -/
def stubeiFristEnde (f : StubeiFrist) (s : Semesterart) (j : Nat) : Option Datum :=
  let ende : Datum := match f, s with
    | .erlassAntrag, .winter => ⟨j, 9, 30⟩
    | .erlassAntrag, .sommer => ⟨j, 2, Datum.tageImMonat j 2⟩
    | .beurlaubungBis, .winter => ⟨j, 11, 30⟩
    | .beurlaubungBis, .sommer => ⟨j, 4, 30⟩
    | .rueckerstattungAntrag, s => semesterEnde s j
  if Datum.lt ende stubeiAb then none else some ende

/-- Die Fristen für das Wintersemester 2026/27 und das Sommersemester 2027 (28. Februar 2027 ist ein Sonntag), für das
    Schaltjahr 2028 der 29. Februar, und davor `none`. -/
theorem stubei_fristen :
    stubeiFristEnde .erlassAntrag .winter 2026 = some ⟨2026, 9, 30⟩ ∧
    stubeiFristEnde .erlassAntrag .sommer 2027 = some ⟨2027, 2, 28⟩ ∧
    stubeiFristEnde .erlassAntrag .sommer 2028 = some ⟨2028, 2, 29⟩ ∧
    stubeiFristEnde .rueckerstattungAntrag .winter 2027 = some ⟨2028, 2, 29⟩ ∧
    stubeiFristEnde .rueckerstattungAntrag .winter 2026 = some ⟨2027, 2, 28⟩ ∧
    stubeiFristEnde .rueckerstattungAntrag .sommer 2027 = some ⟨2027, 9, 30⟩ ∧
    stubeiFristEnde .beurlaubungBis .winter 2026 = some ⟨2026, 11, 30⟩ ∧
    stubeiFristEnde .beurlaubungBis .sommer 2027 = some ⟨2027, 4, 30⟩ ∧
    stubeiFristEnde .erlassAntrag .winter 2022 = none ∧
    stubeiFristEnde .beurlaubungBis .sommer 2022 = none := by decide

/-- § 4 Abs 5 Studienbeitragsverordnung: die abweichende Regelung der Hochschule zum Antrag auf Erlass. -/
inductive Hochschulregel where
  /-- Keine abweichende Regelung. -/
  | keine
  /-- Die Hochschule nennt einen anderen letzten Tag. -/
  | bis (letzterTag : Datum)
  /-- Nicht bekannt. -/
  | nichtBekannt

/-- § 4 Abs 5 Studienbeitragsverordnung: Ist der Antrag auf Erlass am Tag `antrag` rechtzeitig? Sonst ist der Beitrag
    zu entrichten. -/
def erlassAntragRechtzeitig (regel : Hochschulregel) (s : Semesterart) (j : Nat) (antrag : Datum) : Option Wertung :=
  (stubeiFristEnde .erlassAntrag s j).map fun ende => match regel with
    | .keine => bisStichtag ende antrag
    | .bis t => bisStichtag t antrag
    | .nichtBekannt => .offen

/-- § 4 Abs 7 und 8 Studienbeitragsverordnung: Ist der Antrag auf Rückerstattung am Tag `antrag` rechtzeitig? -/
def rueckerstattungAntragRechtzeitig (s : Semesterart) (j : Nat) (antrag : Datum) : Option Wertung :=
  (stubeiFristEnde .rueckerstattungAntrag s j).map fun ende => bisStichtag ende antrag

/-- Sommersemester 2027: Der Erlass wird bis 28. Februar (Sonntag, daher am 1. März offen) beantragt, die
    Rückerstattung bis 30. September. -/
theorem beispiel_antragsfristen :
    erlassAntragRechtzeitig .keine .sommer 2027 ⟨2027, 2, 28⟩ = some .ja ∧
    erlassAntragRechtzeitig .keine .sommer 2027 ⟨2027, 3, 1⟩ = some .offen ∧
    erlassAntragRechtzeitig .keine .sommer 2027 ⟨2027, 3, 2⟩ = some .nein ∧
    erlassAntragRechtzeitig (.bis ⟨2027, 3, 31⟩) .sommer 2027 ⟨2027, 3, 31⟩ = some .ja ∧
    erlassAntragRechtzeitig .nichtBekannt .sommer 2027 ⟨2027, 2, 1⟩ = some .offen ∧
    erlassAntragRechtzeitig .keine .winter 2022 ⟨2022, 9, 1⟩ = none ∧
    rueckerstattungAntragRechtzeitig .sommer 2027 ⟨2027, 9, 30⟩ = some .ja ∧
    rueckerstattungAntragRechtzeitig .sommer 2027 ⟨2027, 10, 1⟩ = some .nein ∧
    rueckerstattungAntragRechtzeitig .winter 2027 ⟨2028, 2, 29⟩ = some .ja ∧
    rueckerstattungAntragRechtzeitig .winter 2027 ⟨2028, 3, 1⟩ = some .nein := by decide +kernel

/-- Die Ziffern des § 71 Abs 1. -/
inductive Erlassziffer where
  | z1 | z2 | z4 | z5 | z6 | z7 | z8
  deriving DecidableEq

/-- § 4 Abs 4 Studienbeitragsverordnung: für wie viele aufeinander folgende Semester höchstens kann der Erlass auf einmal
    gewährt werden? `none` heißt für die gesamte Studiendauer (Z 7, Behinderung). -/
def erlassHoechstensSemester : Erlassziffer → Option Nat
  | .z6 | .z8 => some 2
  | .z7 => none
  | .z1 | .z2 | .z4 | .z5 => some 1

example : erlassHoechstensSemester .z6 = some 2 ∧ erlassHoechstensSemester .z8 = some 2 ∧
    erlassHoechstensSemester .z7 = none ∧ erlassHoechstensSemester .z1 = some 1 ∧
    erlassHoechstensSemester .z2 = some 1 ∧ erlassHoechstensSemester .z4 = some 1 ∧
    erlassHoechstensSemester .z5 = some 1 := by decide

/-- Grenzfälle: Ohne den Grund genügt der Nachweis der Dauer nicht; eine eigene Frist der Hochschule (15. Jänner 2027)
    ersetzt die der Verordnung. -/
theorem beispiel_grenzen_erlass :
    erlassZ6 ⟨true, .euEwr, .nein, .nein, .nein, some ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩, .nein, .ja⟩, none, false⟩ = .nein ∧
    erlassAntragRechtzeitig (.bis ⟨2027, 1, 15⟩) .sommer 2027 ⟨2027, 1, 15⟩ = some .ja ∧
    erlassAntragRechtzeitig (.bis ⟨2027, 1, 15⟩) .sommer 2027 ⟨2027, 1, 20⟩ = some .nein := by decide +kernel

/-! ## § 71 Abs 5 und 6: Beurlaubung und Befreiung -/

/-- § 71 Abs 5 Satz 1 HG: Beurlaubte zahlen keinen Studienbeitrag. `beitrag` ist, was sonst anfiele. -/
def mitBeurlaubung (beitrag : Nat) (beurlaubt : Bool) : Nat := if beurlaubt then 0 else beitrag

/-- Wer beurlaubt ist, zahlt nichts (ausgewiesen: entfaltet nur `mitBeurlaubung`). -/
theorem beurlaubt_kein_beitrag (b : Nat) : mitBeurlaubung b true = 0 := rfl

/-- § 71 Abs 5 Satz 2 HG mit § 4 Abs 8 Studienbeitragsverordnung: Ist ein bereits bezahlter Beitrag auf Antrag
    rückzuerstatten? Beurlaubung während des Semesters wegen unvorhergesehenen und unabwendbaren Grundes, die
    beurlaubten Vorlesungstage sind mehr als die Hälfte der Vorlesungstage (die lehrveranstaltungsfreie Zeit zählt
    nicht), die Beurlaubung ist bis 30. November bzw. 30. April erfolgt (`beurlaubtAm`) und der Antrag (`antrag`,
    `none`: keiner gestellt) bis Semesterende. `none` für Semester, deren Fristen vor dem 1. Oktober 2022 liegen.
    `some .nein` heißt nur: nicht nach Abs 5 (Abs 5a ist nicht modelliert). -/
def rueckerstattung (s : Semesterart) (j : Nat) (unvorhergesehenUnabwendbar waehrendSemester bezahlt : Bool)
    (beurlaubtAm : Datum) (antrag : Option Datum) (tageBeurlaubt tageVorlesung : Nat) : Option Wertung :=
  (stubeiFristEnde .beurlaubungBis s j).bind fun beurlaubtBis =>
  (stubeiFristEnde .rueckerstattungAntrag s j).map fun antragBis =>
    match antrag with
    | none => .nein
    | some a =>
      (Wertung.ofBool (unvorhergesehenUnabwendbar && waehrendSemester && bezahlt &&
          decide (tageVorlesung < 2 * tageBeurlaubt))).und
        ((bisStichtag beurlaubtBis beurlaubtAm).und (bisStichtag antragBis a))

/-- **Grenzfälle** (Sommersemester 2027): genau die Hälfte genügt nicht; die Beurlaubung nach dem 30. April (Freitag; 3.
    Mai Montag) und der Antrag nach dem 30. September (Donnerstag) schließen aus. -/
theorem beispiel_rueckerstattung :
    rueckerstattung .sommer 2027 true true true ⟨2027, 4, 1⟩ (some ⟨2027, 4, 2⟩) 50 100 = some .nein ∧
    rueckerstattung .sommer 2027 true true true ⟨2027, 4, 1⟩ (some ⟨2027, 4, 2⟩) 51 100 = some .ja ∧
    rueckerstattung .sommer 2027 false true true ⟨2027, 4, 1⟩ (some ⟨2027, 4, 2⟩) 80 100 = some .nein ∧
    rueckerstattung .sommer 2027 true false true ⟨2027, 4, 1⟩ (some ⟨2027, 4, 2⟩) 80 100 = some .nein ∧
    rueckerstattung .sommer 2027 true true false ⟨2027, 4, 1⟩ (some ⟨2027, 4, 2⟩) 80 100 = some .nein ∧
    rueckerstattung .sommer 2027 true true true ⟨2027, 4, 1⟩ none 80 100 = some .nein ∧
    rueckerstattung .sommer 2027 true true true ⟨2027, 4, 30⟩ (some ⟨2027, 9, 30⟩) 80 100 = some .ja ∧
    rueckerstattung .sommer 2027 true true true ⟨2027, 5, 3⟩ (some ⟨2027, 9, 30⟩) 80 100 = some .nein ∧
    rueckerstattung .sommer 2027 true true true ⟨2027, 4, 30⟩ (some ⟨2027, 10, 1⟩) 80 100 = some .nein ∧
    rueckerstattung .winter 2025 true true true ⟨2025, 11, 30⟩ (some ⟨2026, 1, 15⟩) 80 100 = some .ja ∧
    rueckerstattung .winter 2025 true true true ⟨2025, 12, 1⟩ (some ⟨2026, 1, 15⟩) 80 100 = some .offen ∧
    rueckerstattung .sommer 2022 true true true ⟨2022, 4, 1⟩ (some ⟨2022, 4, 2⟩) 80 100 = none := by decide +kernel

/-- § 71 Abs 6 Satz 3 HG: Ist die am Tag `entschieden` getroffene Entscheidung über die Befreiung innerhalb der
    vier Wochen ab dem Antrag? Bis zum 28. Tag `ja`; an einem freien Endtag bis zum nächsten Werktag `offen`, danach
    `nein`. -/
def befreiungFristgerecht (antrag entschieden : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage antrag 28) entschieden

example : befreiungFristgerecht ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = .ja ∧ befreiungFristgerecht ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = .nein ∧
    befreiungFristgerecht ⟨2027, 1, 9⟩ ⟨2027, 2, 8⟩ = .offen := by decide +kernel

end AustrianLawLean.HG.Beitrag
