import AustrianLawLean.HSG.Beitrag
import AustrianLawLean.UG.Studium

/-!
# Studienbeitrag und Erlass (§§ 62, 91, 92 UG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 62
(`NOR40269710`), § 91 (`NOR40269698`), § 92 (`NOR40269699`). Am 30. Dezember 2026 gelesen, ebenso
die Fassungen vom 1. Jänner und 1. September 2027: unverändert.

Fassung: RIS, Studienbeitragsverordnung (Gesetzesnummer `20010724`), gelesen am 30. Dezember 2026:
§ 2 (`NOR40246753`), § 3 (`NOR40246754`), § 4 (`NOR40246755`), § 4a (`NOR40281337`), § 4b (`NOR40281338`).

Zitate:
* **§ 62 Abs 1 Satz 4 UG:** „Die Studierenden sind verpflichtet, für das Wintersemester bis
  31. Oktober und für das Sommersemester bis 31. März der Universität, an der eine Zulassung zum
  Studium besteht, die Fortsetzung des Studiums zu melden.“
* **§ 62 Abs 2 UG:** „Die Meldung der Fortsetzung des Studiums ist unwirksam, solange die
  Studierendenbeiträge samt allfälliger Sonderbeiträge nach den Bestimmungen des HSG 2014 und die
  allfälligen Studienbeiträge nicht eingelangt sind.“
* **§ 91 Abs 1 UG (Auszug):** „Ordentliche Studierende mit der Staatsangehörigkeit eines EU- oder
  EWR-Staates und ordentliche Studierende, denen Österreich auf Grund eines völkerrechtlichen
  Vertrages dieselben Rechte für den Berufszugang zu gewähren hat wie österreichischen
  Staatsangehörigen, und ordentliche Studierende, die unter die Personengruppen gemäß der
  Personengruppenverordnung, fallen, sowie ordentliche Studierende aus Drittstaaten, die über eine
  andere Aufenthaltsberechtigung als jene für Studierende gemäß § 64 NAG verfügen, haben, wenn sie
  die vorgesehene Studienzeit 1. eines Bachelor- oder Masterstudiums, wobei 30 ECTS-Anrechnungspunkte
  einem Semester entsprechen, 2. eines Doktoratsstudiums, eines kombinierten Master- und
  Doktoratsstudiums oder eines Studienabschnittes eines Diplomstudiums, […] um mehr als zwei Semester
  überschreiten, einen Studienbeitrag von 363,36 Euro für jedes Semester zu entrichten.“
* **§ 91 Abs 2 UG:** „Ordentliche Studierende aus Drittstaaten, die nicht unter Abs. 1 fallen und
  die über eine Aufenthaltsberechtigung für Studierende gemäß § 64 NAG verfügen, haben einen
  Studienbeitrag von 726,72 Euro für jedes Semester zu entrichten.“
* **§ 91 Abs 3 UG:** „Außerordentliche Studierende, die ausschließlich zum Besuch einzelner
  Lehrveranstaltungen aus wissenschaftlichen Fächern zugelassen sind, haben unabhängig von ihrer
  Staatsangehörigkeit einen Studienbeitrag von 363,36 Euro für jedes Semester zu entrichten.“
* **§ 91 Abs 4 Satz 1 UG:** „Studierende, die zu mehreren Studien, auch an mehreren Universitäten
  und Pädagogischen Hochschulen, zugelassen sind, haben den Studienbeitrag nur einmal zu
  entrichten.“
* **§ 91 Abs 5 Satz 1 UG:** „Der Studienbeitrag ist für jedes Semester im Voraus zu entrichten.“
* **§ 92 Abs 1 UG (Auszug):** „Der Studienbeitrag ist ordentlichen Studierenden insbesondere zu
  erlassen 1. für die Semester, in denen sie nachweislich Studien oder Praxiszeiten im Rahmen von
  transnationalen EU-, staatlichen oder universitären Mobilitätsprogrammen absolvieren werden; 2. für
  die Semester, in denen sie auf Grund verpflichtender Bestimmungen im Curriculum Studien im Ausland
  absolvieren werden; […] 4. welche die Voraussetzungen gemäß § 91 Abs. 1 erfüllen, auch bei
  Überschreitung des in Abs. 1 festgelegten Zeitraumes für Semester, in denen sie nachweislich mehr
  als zwei Monate durch Krankheit oder Schwangerschaft bzw. durch Kinderbetreuungspflichten von
  Kindern bis zum 7. Geburtstag oder einem allfälligen späteren Schuleintritt oder durch andere
  gleichartige Betreuungspflichten am Studium gehindert waren; […] 6. welche die Voraussetzungen
  gemäß § 91 Abs. 1 erfüllen, auch bei Überschreitung des in Abs. 1 festgelegten Zeitraumes, wenn
  eine Behinderung nach bundesgesetzlichen Vorschriften mit mindestens 50 % festgestellt ist; 7. wenn
  sie im vergangenen Semester Studienbeihilfe gemäß dem Studienförderungsgesetz 1992, BGBl. Nr.
  305/1992, bezogen haben oder im laufenden Semester beziehen.“
* **§ 92 Abs 2 Satz 1 UG:** „Über den Antrag auf Erlass des Studienbeitrages entscheidet das
  Rektorat.“
* **§ 92 Abs 4 UG:** „Sofern Studierende den Erlass des Studienbeitrages durch unvollständige oder
  unwahre Angaben maßgebender Tatsachen schuldhaft veranlasst oder erschlichen haben, haben sie
  unbeschadet strafrechtlicher Verantwortlichkeit den doppelten Studienbeitrag zu entrichten.“
* **§ 92 Abs 5 Satz 1 UG:** „Studierende, die beurlaubt sind, haben keinen Studienbeitrag zu
  entrichten.“
* **§ 4 Abs 5 Studienbeitragsverordnung (Auszug):** „Der Antrag auf Erlass des Studienbeitrages ist
  bis längstens 30. September bzw. 28. oder 29. Februar (letzter Tag vor Beginn des betreffenden
  Semesters) zu stellen, sofern von der jeweiligen Universität oder Pädagogischen Hochschule keine
  abweichende Regelung getroffen wird.“
* **§ 4 Abs 7 Satz 1 Studienbeitragsverordnung:** „Wenn die Nachweise für den Erlass nicht
  fristgerecht erbracht werden können, kann ein Antrag auf Rückerstattung des Studienbeitrages für
  das Wintersemester bis 28. oder 29. Februar, ein Antrag auf Rückerstattung des Studienbeitrages für
  das Sommersemester bis 30. September gestellt werden.“
* **§ 4b Studienbeitragsverordnung:** „Studierenden mit ukrainischer Staatsangehörigkeit an
  Universitäten gemäß § 1 Z 1 ist der Studienbeitrag für das Wintersemester 2026/2027 zu erlassen bzw.
  rückzuerstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Zur Frage, ob bei mehreren Studien schon die Überschreitung in einem genügt, fand die
Volltextsuche beim VwGH und BVwG (30. 12. 2026) keine Entscheidung; der Wortlaut des § 91 Abs 1
(„eines … Studiums“) spricht dafür.

## Befunde

* **Meist gar kein Studienbeitrag (`innerhalb_toleranz_nichts`):** Für EU/EWR-Studierende (und
  gleichgestellte Gruppen) fällt der Studienbeitrag erst an, wenn die vorgesehene Studienzeit um mehr
  als zwei Semester überschritten ist. Ein Bachelorstudium zu 180 ECTS (sechs Semester) kostet daher
  bis einschließlich dem achten Semester nichts, ab dem neunten 363,36 Euro je Semester.
* **Studienbeihilfe entlastet (`beihilfe_erlaesst_beitrag`):** Wer im vorigen oder im laufenden Semester
  Studienbeihilfe bezieht, bekommt den Studienbeitrag auf Antrag erlassen (§ 92 Abs 1 Z 7). Das ist
  auch im neunten Semester ein Erlass, und er gilt auch, wenn ein Wechsel die Studienbeihilfe
  beendet hat: das **vergangene** Semester mit Beihilfe genügt.
* **Der ÖH-Beitrag bleibt (`erlass_betrifft_oeh_nicht`):** Auch bei Erlass des Studienbeitrags
  ist die Meldung der Fortsetzung erst wirksam, wenn der ÖH-Beitrag eingelangt ist (§ 62 Abs 2 UG,
  § 38 Abs 4 HSG 2014).
* **Außerordentliche bekommen keinen Erlass nach Abs 1 (`ausserordentlich_kein_erlass_nach_abs1`):**
  § 92 Abs 1 gilt nur für ordentliche Studierende. Außerordentlichen kann nur das Rektorat nach Abs 2a
  Gründe festlegen. Frühere Fassungen dieses Moduls gaben ihnen auch den Erlass nach Abs 1.
* **Drittstaaten zahlen doppelt (`drittstaat_immer`):** Studierende aus Drittstaaten mit
  Studierenden-Aufenthaltstitel zahlen ab dem ersten Semester 726,72 Euro, ohne Toleranzsemester.
  Die Erlassgründe nach § 92 gelten für sie nur, soweit sie nicht auf das Überschreiten abstellen.

**Annahmen:** (1) Die Semesterzahl `semesterNr` ist die Zahl der Semester im aktuellen Studium. Ob
Semester eines früheren Studiums bei einem Wechsel angerechnet werden (die Studienbeitragsverordnung
regelt das), ist hier nicht modelliert; der Aufrufer gibt die zählende Semesterzahl vor. (2) Die
Staatsangehörigkeit ist als `Gruppe` übergeben. (3) Der Erlass nach § 92 Abs 1 ist ein Anspruch auf
Antrag; das Modell sagt nur, dass er zusteht (`erlassAufAntrag`), nicht, dass er schon ausgesprochen
ist.

## Nicht modelliert

* Die Zählung der Semester (§ 3 Studienbeitragsverordnung: je Studium, ein Wechsel der Universität zählt
  nicht mit), die Personengruppenverordnung, Erweiterungsstudien (§ 91 Abs 1 Z 3 und 4), die Aufteilung bei
  mehreren Universitäten (§ 91 Abs 5), die Befreiung durch Verordnung (§ 92 Abs 6), nachträgliche
  Entrichtung nach § 92 Abs 3, Rückerstattung nach § 92 Abs 5 und 5a, die Liste der Staaten nach Z 3a.
* Die Frist der Universität für die Zahlung (§ 61 Abs 1, § 62 Abs 1); spätester Tag der Meldung siehe
  `UG/Studium.lean`. Sommersemester 2027 für Studierende mit ukrainischer Staatsangehörigkeit ist noch
  nicht geregelt.

* @nicht-modelliert 20002128/p62/abs1: Fristen der Universität; der späteste Tag der Meldung steht in `UG/Studium.lean`.
* @nicht-modelliert 20002128/p62/abs3: Wirkungsdauer der Meldung.
* @nicht-modelliert 20002128/p62/abs4: Studienbestätigungen.
* @nicht-modelliert 20002128/p62/abs5: Vermerk im Studierendenausweis.
* @nicht-modelliert 20002128/p91/abs4: Einmalige Zahlung bei mehreren Studien.
* @nicht-modelliert 20002128/p91/abs5: Zahlung im Voraus und Aufteilung zwischen den Einrichtungen.
* @nicht-modelliert 20002128/p91/abs6: Ermächtigung zur Verordnung.
* @nicht-modelliert 20002128/p92/abs2: Zuständigkeit des Rektorats.
* @nicht-modelliert 20002128/p92/abs3: Nachzahlung ohne Auslandsaufenthalt.
* @nicht-modelliert 20002128/p92/abs4: Doppelte Zahlung bei falschen Angaben.
* @nicht-modelliert 20002128/p92/abs5a: Rückerstattung bei Studienleistungsvereinbarung.
* @nicht-modelliert 20002128/p92/abs6: Befreiung durch Verordnung ohne Rechtsanspruch.
* @nicht-modelliert 20010724/p4/abs1: Antragstellung je Einrichtung und Erlass von Amts wegen.
* @nicht-modelliert 20010724/p4/abs2: Art der Nachweise.
* @nicht-modelliert 20010724/p4/abs3: Nachweis je Semester.
* @nicht-modelliert 20010724/p4/abs4: Dauer des gewährten Erlasses.
* @nicht-modelliert 20010724/p4/abs5/satz2: Folge der versäumten Frist (Zahlung), im Baum als Text.
* @nicht-modelliert 20010724/p4/abs7/satz2: Rückerstattung nur bei der Einrichtung der Zahlung, im Baum als Text.
* @nicht-modelliert 20010724/p4/abs6: Aufbewahrung der Nachweise.
* @nicht-modelliert 20010724/p4/abs8: Rückerstattung bei Beurlaubung während des Semesters, in § 92 Abs 5 UG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 91, 92 UG | `innerhalb_toleranz_nichts`, `beihilfe_erlaesst_beitrag`, `drittstaat_immer`, `erlass_betrifft_oeh_nicht`, `ausserordentlich_kein_erlass_nach_abs1`

namespace AustrianLawLean.UG.Studienbeitrag

/-- Gruppen von Studierenden nach § 91. -/
inductive Gruppe where
  /-- § 91 Abs 1: EU- und EWR-Staatsangehörige, Gleichgestellte, Personengruppenverordnung,
      Drittstaatsangehörige ohne Studierenden-Aufenthaltstitel (ordentliche Studierende). -/
  | euEwrGleichgestellt
  /-- § 91 Abs 2: Drittstaaten mit Aufenthaltsberechtigung für Studierende (§ 64 NAG). -/
  | drittstaatStudierende
  /-- § 91 Abs 3: außerordentliche Studierende nur für einzelne Lehrveranstaltungen. -/
  | ausserordentlichEinzelne
  deriving DecidableEq, Repr

/-- § 91 Abs 1 und 3: Studienbeitrag in Cent (363,36 Euro). -/
def beitragStandardCent : Nat := 36336

/-- § 91 Abs 2: Studienbeitrag in Cent (726,72 Euro). -/
def beitragDrittstaatCent : Nat := 72672

/-- § 91 Abs 1: Das Semester `semesterNr` liegt um mehr als zwei Semester über der vorgesehenen
    Studienzeit (`vorgesehen` in Semestern).
    * @key 20002128/p91/abs1 -/
def ueberschritten (vorgesehen semesterNr : Nat) : Bool := decide (vorgesehen + 2 < semesterNr)

/-- Gründe für den Erlass nach § 92 (Parameter, soweit modelliert). -/
structure Erlass where
  /-- Z 1: Studien oder Praxiszeiten im Rahmen von Mobilitätsprogrammen. -/
  mobilitaet : Bool
  /-- Z 2: Auslandsstudium aufgrund des Curriculums. -/
  auslandCurriculum : Bool
  /-- Z 4: mehr als zwei Monate durch Krankheit, Schwangerschaft oder Betreuungspflichten am Studium
      gehindert (nur bei Überschreitung der Studienzeit nötig). -/
  gehindert : Bool
  /-- Z 6: Behinderung von mindestens 50 Prozent (nur bei Überschreitung nötig). -/
  behinderung50 : Bool
  /-- Z 7: Studienbeihilfe im vergangenen oder im laufenden Semester. -/
  beihilfe : Bool
  /-- Z 3: Partnerschaftsabkommen der zuletzt besuchten ausländischen Einrichtung mit gegenseitigem Erlass. -/
  partnerschaft : Bool
  /-- Z 3a: Staatsangehörigkeit eines in der Studienbeitragsverordnung genannten (ärmsten) Staates. -/
  ldc : Bool
  /-- § 4a, 4b Studienbeitragsverordnung: ukrainische Staatsangehörigkeit und ein erfasstes Semester
      (Wintersemester 2026/27). -/
  ukraine : Bool
  /-- § 92 Abs 2a: ein Grund, den das Rektorat für außerordentliche Studierende festgelegt hat. -/
  rektoratsgrund : Bool
  deriving DecidableEq, Repr

/-- Kein Erlassgrund; Ausgangspunkt für Beispiele. -/
def Erlass.keine : Erlass :=
  { mobilitaet := false, auslandCurriculum := false, gehindert := false, behinderung50 := false, beihilfe := false,
    partnerschaft := false, ldc := false, ukraine := false, rektoratsgrund := false }

/-- Ergebnis für ein Semester. -/
inductive Ergebnis where
  /-- Keine Beitragspflicht: Studienzeit nicht um mehr als zwei Semester überschritten
      (§ 91 Abs 1), oder beurlaubt (§ 92 Abs 5). -/
  | keineBeitragspflicht
  /-- Ein Erlassgrund nach § 92 Abs 1 liegt vor; der Studienbeitrag ist auf Antrag zu erlassen
      (§ 92 Abs 2: Entscheidung des Rektorats). -/
  | erlassAufAntrag
  /-- Der Studienbeitrag in Cent ist im Voraus zu entrichten (§ 91 Abs 5). -/
  | zuZahlen (cent : Nat)
  deriving DecidableEq, Repr

/-- § 4 Abs 5 Studienbeitragsverordnung: letzter Tag für den Antrag auf Erlass, wenn die Universität
    nichts anderes regelt (im Sommersemester 28. oder 29. Februar, hier der 28.).
    * @key 20010724/p4/abs5/satz1 -/
def erlassAntragBis : Studium.Semesterart → Studium.Tag
  | .winter => ⟨9, 30⟩
  | .sommer => ⟨2, 28⟩

/-- § 4 Abs 7 Studienbeitragsverordnung: letzter Tag für den Antrag auf Rückerstattung, wenn die
    Nachweise nicht rechtzeitig erbracht werden konnten.
    * @key 20010724/p4/abs7/satz1 -/
def rueckerstattungAntragBis : Studium.Semesterart → Studium.Tag
  | .winter => ⟨2, 28⟩
  | .sommer => ⟨9, 30⟩

/-- § 92 Abs 1: Gibt es einen Erlassgrund? Z 4 und 6 sind nur relevant, wenn die Studienzeit
    überschritten ist (die Toleranz ist ohnehin beitragsfrei); Z 1, 2 und 7 gelten allgemein.
    * @key 20002128/p92/abs1 -/
def hatErlassgrund (e : Erlass) (ueberschrittenZeit : Bool) : Bool :=
  e.mobilitaet || e.auslandCurriculum || e.beihilfe || e.partnerschaft || e.ldc || e.ukraine ||
    (ueberschrittenZeit && (e.gehindert || e.behinderung50))

/-- §§ 91, 92 UG: Studienbeitrag für ein Semester. `vorgesehen` ist die vorgesehene Studienzeit in
    Semestern, `semesterNr` die Zahl der Semester im Studium (mit dem aktuellen), `beurlaubt` die
    Beurlaubung (§ 92 Abs 5).
    * @key 20002128/p91/abs2
    * @key 20002128/p91/abs3
    * @key 20002128/p92/abs2a
    * @key 20002128/p92/abs5 -/
def studienbeitrag (g : Gruppe) (vorgesehen semesterNr : Nat) (beurlaubt : Bool) (e : Erlass) :
    Ergebnis :=
  if beurlaubt then .keineBeitragspflicht
  else match g with
    | .euEwrGleichgestellt =>
        if !ueberschritten vorgesehen semesterNr then .keineBeitragspflicht
        else if hatErlassgrund e true then .erlassAufAntrag
        else .zuZahlen beitragStandardCent
    | .drittstaatStudierende =>
        if hatErlassgrund e false then .erlassAufAntrag else .zuZahlen beitragDrittstaatCent
    | .ausserordentlichEinzelne =>
        if e.rektoratsgrund || e.ukraine then .erlassAufAntrag else .zuZahlen beitragStandardCent

/-- Beispiele: jeder Ausgang. Bachelor mit sechs Semestern: Semester 8 frei, Semester 9 363,36 Euro,
    mit Beihilfe im Vorsemester erlassen; Drittstaat zahlt gleich 726,72 Euro; Beurlaubung befreit. -/
example :
    studienbeitrag .euEwrGleichgestellt 6 8 false Erlass.keine = .keineBeitragspflicht ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false Erlass.keine = .zuZahlen 36336 ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false { Erlass.keine with beihilfe := true } = .erlassAufAntrag ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false { Erlass.keine with gehindert := true } = .erlassAufAntrag ∧
    studienbeitrag .euEwrGleichgestellt 6 9 true Erlass.keine = .keineBeitragspflicht ∧
    studienbeitrag .drittstaatStudierende 6 1 false Erlass.keine = .zuZahlen 72672 ∧
    studienbeitrag .drittstaatStudierende 6 1 false { Erlass.keine with beihilfe := true } = .erlassAufAntrag ∧
    studienbeitrag .ausserordentlichEinzelne 0 1 false Erlass.keine = .zuZahlen 36336 := by
  decide

/-- Befund: Innerhalb der Toleranz (höchstens zwei Semester über der Studienzeit) fällt für
    EU/EWR-Studierende kein Studienbeitrag an. -/
theorem innerhalb_toleranz_nichts (v n : Nat) (h : n ≤ v + 2) (e : Erlass) :
    studienbeitrag .euEwrGleichgestellt v n false e = .keineBeitragspflicht := by
  have : ueberschritten v n = false := by simp [ueberschritten]; omega
  simp [studienbeitrag, this]

/-- Befund: Studienbeihilfe im vergangenen oder laufenden Semester führt in der
    Überschreitungsphase zum Erlass statt zur Zahlung. -/
theorem beihilfe_erlaesst_beitrag (v n : Nat) (h : v + 2 < n) :
    studienbeitrag .euEwrGleichgestellt v n false { Erlass.keine with beihilfe := true } = .erlassAufAntrag := by
  have : ueberschritten v n = true := by simp [ueberschritten]; omega
  simp [studienbeitrag, this, hatErlassgrund]

/-- Befund: Drittstaatsangehörige mit Studierenden-Aufenthaltstitel zahlen ab dem ersten Semester
    den doppelten Satz, ohne Toleranz, wenn kein Erlassgrund vorliegt. -/
theorem drittstaat_immer (v n : Nat) :
    studienbeitrag .drittstaatStudierende v n false Erlass.keine = .zuZahlen (2 * beitragStandardCent) := by
  simp [studienbeitrag, hatErlassgrund, Erlass.keine, beitragDrittstaatCent, beitragStandardCent]

/-- Der Erlass erhöht nie den Betrag: Mit einem zusätzlichen Erlassgrund ist das Ergebnis nie
    `zuZahlen`, wenn es ohne Beitrag schon keine Zahlung gab. Hier konkret für EU/EWR: Ist nach der
    Regel `zuZahlen`, dann gibt es keinen Erlassgrund. -/
theorem zuZahlen_nur_ohne_erlass (v n : Nat) (b : Bool) (e : Erlass) (c : Nat)
    (h : studienbeitrag .euEwrGleichgestellt v n b e = .zuZahlen c) :
    hatErlassgrund e true = false := by
  unfold studienbeitrag at h
  cases b <;> simp at h
  all_goals
    by_cases h1 : ueberschritten v n = true
    · simp [h1] at h
      by_cases h2 : hatErlassgrund e true = true <;> simp [h2] at h ⊢
    · simp at h1; simp [h1] at h

/-- Befund: Außerordentliche Studierende bekommen aus den Gründen des § 92 Abs 1 keinen Erlass. -/
theorem ausserordentlich_kein_erlass_nach_abs1 (v n : Nat) (e : Erlass)
    (h : e.rektoratsgrund = false) (hu : e.ukraine = false) :
    studienbeitrag .ausserordentlichEinzelne v n false e = .zuZahlen beitragStandardCent := by
  simp [studienbeitrag, h, hu]

/-- Befund: Jeder einzelne der allgemeinen Gründe genügt; ohne Grund gibt es keinen Erlass. -/
theorem jeder_grund_genuegt :
    hatErlassgrund { Erlass.keine with mobilitaet := true } false = true ∧ hatErlassgrund { Erlass.keine with auslandCurriculum := true } false = true ∧
    hatErlassgrund { Erlass.keine with beihilfe := true } false = true ∧ hatErlassgrund { Erlass.keine with partnerschaft := true } false = true ∧
    hatErlassgrund { Erlass.keine with ldc := true } false = true ∧ hatErlassgrund { Erlass.keine with ukraine := true } false = true ∧
    hatErlassgrund { Erlass.keine with gehindert := true } false = false ∧ hatErlassgrund { Erlass.keine with behinderung50 := true } false = false ∧
    hatErlassgrund { Erlass.keine with gehindert := true } true = true ∧ hatErlassgrund { Erlass.keine with behinderung50 := true } true = true ∧
    hatErlassgrund Erlass.keine true = false := by
  decide

/-- Befund: Mit Studierenden-Aufenthaltstitel helfen Krankheit und Behinderung nicht, außerordentlichen Studierenden nur
    ein Grund des Rektorats oder die ukrainische Staatsangehörigkeit. -/
theorem drittstaat_und_ausserordentlich :
    studienbeitrag .drittstaatStudierende 6 9 false { Erlass.keine with gehindert := true, behinderung50 := true } = .zuZahlen beitragDrittstaatCent ∧
    studienbeitrag .ausserordentlichEinzelne 0 1 false { Erlass.keine with rektoratsgrund := true } = .erlassAufAntrag ∧
    studienbeitrag .ausserordentlichEinzelne 0 1 false { Erlass.keine with ukraine := true } = .erlassAufAntrag := by
  decide

/-- Befund: Die Fristen der Studienbeitragsverordnung für Erlass und Rückerstattung. -/
theorem antragsfristen :
    erlassAntragBis .winter = ⟨9, 30⟩ ∧ erlassAntragBis .sommer = ⟨2, 28⟩ ∧
    rueckerstattungAntragBis .winter = ⟨2, 28⟩ ∧ rueckerstattungAntragBis .sommer = ⟨9, 30⟩ := by
  decide

/-! ## Meldung der Fortsetzung (§ 62 Abs 2 UG, § 38 Abs 4 HSG 2014) -/

/-- Zu zahlender Betrag (Cent) aus dem Ergebnis: bei Erlass und Beitragsfreiheit null. -/
def faellig : Ergebnis → Nat
  | .keineBeitragspflicht => 0
  | .erlassAufAntrag => 0
  | .zuZahlen c => c

/-- § 62 Abs 2: Die Meldung der Fortsetzung des Studiums ist unwirksam, solange der ÖH-Beitrag oder
    der Studienbeitrag nicht eingelangt sind. Der Studienbeitrag zählt nur, wenn er zu zahlen ist
    (nicht bei Beitragsfreiheit; bei Erlass: er muss nicht gezahlt werden, sobald der Erlass
    gewährt ist, hier als Parameter `erlassGewaehrt`).
    * @key 20002128/p62/abs2 -/
def meldungWirksam (sb : Ergebnis) (erlassGewaehrt oehBetragEingelangt sbEingelangt : Bool)
    (oeh : HSG.Beitrag.Pflicht) : Bool :=
  HSG.Beitrag.vorausgesetztErfuellt oeh oehBetragEingelangt &&
    (match sb with
     | .keineBeitragspflicht => true
     | .erlassAufAntrag => erlassGewaehrt || sbEingelangt
     | .zuZahlen _ => sbEingelangt)

/-- Beispiele für jeden Ausgang: Ohne ÖH-Beitrag ist die Meldung auch bei Beitragsfreiheit
    unwirksam; mit ÖH-Beitrag und Beitragsfreiheit wirksam; bei Studienbeitrag ohne Zahlung
    unwirksam; bei gewährtem Erlass wirksam. -/
example :
    meldungWirksam .keineBeitragspflicht false false false (.zuZahlen 2500) = false ∧
    meldungWirksam .keineBeitragspflicht false true false (.zuZahlen 2500) = true ∧
    meldungWirksam (.zuZahlen 36336) false true false (.zuZahlen 2500) = false ∧
    meldungWirksam (.zuZahlen 36336) false true true (.zuZahlen 2500) = true ∧
    meldungWirksam .erlassAufAntrag true true false (.zuZahlen 2500) = true ∧
    meldungWirksam .erlassAufAntrag false true false (.zuZahlen 2500) = false := by
  decide

/-- Befund: Der ÖH-Beitrag wird durch keinen Studienbeitragserlass ersetzt: Ist der ÖH-Beitrag zu
    zahlen und nicht eingelangt, ist die Meldung unwirksam, was auch immer beim Studienbeitrag gilt. -/
theorem erlass_betrifft_oeh_nicht (sb : Ergebnis) (erlass sbE : Bool) (betrag : Nat) :
    meldungWirksam sb erlass false sbE (.zuZahlen betrag) = false := by
  simp [meldungWirksam, HSG.Beitrag.vorausgesetztErfuellt]

end AustrianLawLean.UG.Studienbeitrag
