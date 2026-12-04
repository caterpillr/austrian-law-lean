import AustrianLawLean.HSG.Beitrag

/-!
# Studienbeitrag und Erlass (§§ 62, 91, 92 UG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Universitätsgesetz 2002. § 62
(`NOR40269710`), § 91 (`NOR40269698`), § 92 (`NOR40269699`).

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene.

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

* Die Studienbeitragsverordnung (Berechnung der Studienzeit nach Beurlaubung, Wechsel, Mehrfachstudien),
  die Personengruppenverordnung, Erweiterungsstudien (§ 91 Abs 1 Z 3 und 4), die Aufteilung bei
  mehreren Universitäten (§ 91 Abs 5), Erlass nach § 92 Abs 1 Z 3, 3a, Abs 2a, 6 (Befreiung durch
  Verordnung), nachträgliche Entrichtung nach § 92 Abs 3, Rückerstattung nach § 92 Abs 5 und 5a.
* Die Frist für die Zahlung (§ 61 Abs 1, § 62 Abs 1, nach Semesterart; Datumsregeln siehe
  `UG/Studium.lean`).

Keine Rechtsauskunft. Siehe README.
-/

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
    Studienzeit (`vorgesehen` in Semestern). -/
def ueberschritten (vorgesehen semesterNr : Nat) : Bool := decide (vorgesehen + 2 < semesterNr)

/-- Gründe für den Erlass nach § 92 (Parameter, soweit modelliert). -/
structure Erlass where
  /-- Z 1: Studien oder Praxiszeiten im Rahmen von Mobilitätsprogrammen. -/
  mobilitaet : Bool := false
  /-- Z 2: Auslandsstudium aufgrund des Curriculums. -/
  auslandCurriculum : Bool := false
  /-- Z 4: mehr als zwei Monate durch Krankheit, Schwangerschaft oder Betreuungspflichten am Studium
      gehindert (nur bei Überschreitung der Studienzeit nötig). -/
  gehindert : Bool := false
  /-- Z 6: Behinderung von mindestens 50 Prozent (nur bei Überschreitung nötig). -/
  behinderung50 : Bool := false
  /-- Z 7: Studienbeihilfe im vergangenen oder im laufenden Semester. -/
  beihilfe : Bool := false
  deriving DecidableEq, Repr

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

/-- § 92 Abs 1: Gibt es einen Erlassgrund? Z 4 und 6 sind nur relevant, wenn die Studienzeit
    überschritten ist (die Toleranz ist ohnehin beitragsfrei); Z 1, 2 und 7 gelten allgemein. -/
def hatErlassgrund (e : Erlass) (ueberschrittenZeit : Bool) : Bool :=
  e.mobilitaet || e.auslandCurriculum || e.beihilfe ||
    (ueberschrittenZeit && (e.gehindert || e.behinderung50))

/-- §§ 91, 92 UG: Studienbeitrag für ein Semester. `vorgesehen` ist die vorgesehene Studienzeit in
    Semestern, `semesterNr` die Zahl der Semester im Studium (mit dem aktuellen), `beurlaubt` die
    Beurlaubung (§ 92 Abs 5). -/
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
        if hatErlassgrund e false then .erlassAufAntrag else .zuZahlen beitragStandardCent

/-- Beispiele: jeder Ausgang. Bachelor mit sechs Semestern: Semester 8 frei, Semester 9 363,36 Euro,
    mit Beihilfe im Vorsemester erlassen; Drittstaat zahlt gleich 726,72 Euro; Beurlaubung befreit. -/
example :
    studienbeitrag .euEwrGleichgestellt 6 8 false {} = .keineBeitragspflicht ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false {} = .zuZahlen 36336 ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false { beihilfe := true } = .erlassAufAntrag ∧
    studienbeitrag .euEwrGleichgestellt 6 9 false { gehindert := true } = .erlassAufAntrag ∧
    studienbeitrag .euEwrGleichgestellt 6 9 true {} = .keineBeitragspflicht ∧
    studienbeitrag .drittstaatStudierende 6 1 false {} = .zuZahlen 72672 ∧
    studienbeitrag .drittstaatStudierende 6 1 false { beihilfe := true } = .erlassAufAntrag ∧
    studienbeitrag .ausserordentlichEinzelne 0 1 false {} = .zuZahlen 36336 := by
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
    studienbeitrag .euEwrGleichgestellt v n false { beihilfe := true } = .erlassAufAntrag := by
  have : ueberschritten v n = true := by simp [ueberschritten]; omega
  simp [studienbeitrag, this, hatErlassgrund]

/-- Befund: Drittstaatsangehörige mit Studierenden-Aufenthaltstitel zahlen ab dem ersten Semester
    den doppelten Satz, ohne Toleranz, wenn kein Erlassgrund vorliegt. -/
theorem drittstaat_immer (v n : Nat) :
    studienbeitrag .drittstaatStudierende v n false {} = .zuZahlen (2 * beitragStandardCent) := by
  simp [studienbeitrag, hatErlassgrund, beitragDrittstaatCent, beitragStandardCent]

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

/-! ## Meldung der Fortsetzung (§ 62 Abs 2 UG, § 38 Abs 4 HSG 2014) -/

/-- Zu zahlender Betrag (Cent) aus dem Ergebnis: bei Erlass und Beitragsfreiheit null. -/
def faellig : Ergebnis → Nat
  | .keineBeitragspflicht => 0
  | .erlassAufAntrag => 0
  | .zuZahlen c => c

/-- § 62 Abs 2: Die Meldung der Fortsetzung des Studiums ist unwirksam, solange der ÖH-Beitrag oder
    der Studienbeitrag nicht eingelangt sind. Der Studienbeitrag zählt nur, wenn er zu zahlen ist
    (nicht bei Beitragsfreiheit; bei Erlass: er muss nicht gezahlt werden, sobald der Erlass
    gewährt ist, hier als Parameter `erlassGewaehrt`). -/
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
