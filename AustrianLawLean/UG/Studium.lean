import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Studium an der Universität: ECTS, Mindeststudienleistung, StEOP, Erlöschen (§§ 54, 59a, 61, 66, 68 UG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer
`20002128`). § 54 (`NOR40261555`), § 59a (`NOR40261561`), § 61 (`NOR40232349`), § 66
(`NOR40261568`), § 68 (`NOR40261569`).

Zitate:
* **§ 54 Abs 2 UG (Auszug):** „Mit diesen Anrechnungspunkten ist der relative Anteil des mit den
  einzelnen Studienleistungen verbundenen Arbeitspensums zu bestimmen, wobei das Arbeitspensum eines
  Jahres 1 500 Echtstunden zu betragen hat und diesem Arbeitspensum 60 Anrechnungspunkte zugeteilt
  werden.“
* **§ 54 Abs 3 Satz 1 UG:** „Der Arbeitsaufwand für Bachelorstudien hat 180 ECTS-Anrechnungspunkte
  und für Masterstudien mindestens 120 ECTS-Anrechnungspunkte zu betragen.“
* **§ 54 Abs 3 Satz 2 UG:** „Der Arbeitsaufwand für ein Bachelorstudium kann in Ausnahmefällen, wenn
  dies zur Erlangung der Beschäftigungsfähigkeit zwingend erforderlich ist und diese Studiendauer
  international vergleichbar ist, bis zu 240 ECTS-Anrechnungspunkte betragen.“
* **§ 59a Abs 1 UG:** „In Bachelor- und Diplomstudien sind die Studierenden verpflichtet, in jedem
  Studium, zu dem eine Zulassung besteht, in den ersten vier Semestern insgesamt eine Studienleistung
  im Umfang von mindestens 16 ECTS-Anrechnungspunkten zu erbringen. Anerkennungen gemäß § 78 sind nur
  dann auf die Mindeststudienleistung anzurechnen, wenn die der Anerkennung zugrundeliegende Prüfung,
  andere Studienleistung, Tätigkeit und Kompetenz während der betreffenden Semester erbracht wurde.“
* **§ 59a Abs 2 UG:** „ECTS-Anrechnungspunkte für das Erreichen der Mindeststudienleistung nach vier
  Semestern gemäß Abs. 1 können im Wintersemester bis zum 31. Oktober und im Sommersemester bis zum
  31. März erbracht werden. Für die Berechnung der Zahl der ECTS-Anrechnungspunkte ist der Zeitpunkt
  der Absolvierung der Leistung maßgeblich.“
* **§ 59a Abs 3 UG:** „Semester, für die eine Beurlaubung vorliegt, sind in die in Abs. 1
  festgelegten vier Semester nicht einzurechnen.“
* **§ 59a Abs 4 UG:** „Gemäß § 68 Abs. 1 Z 2a erlischt die Zulassung zum Studium mit 1. November bzw.
  mit 1. April, wenn die oder der Studierende die Mindeststudienleistung gemäß Abs. 1 nicht erbracht
  hat.“
* **§ 59a Abs 5 UG:** „Diese Bestimmung gilt nicht für Studierende mit einer Behinderung gemäß § 3
  BGStG.“
* **§ 61 Abs 1 Satz 4 UG:** „Für Zulassungen zu Bachelor- oder Diplomstudien endet die allgemeine
  Zulassungsfrist im Wintersemester am 5. September und im Sommersemester am 5. Februar.“
* **§ 66 Abs 1 Satz 2 UG:** „Die Studieneingangs- und Orientierungsphase findet im ersten Semester
  des Studiums statt und besteht aus mehreren Lehrveranstaltungen, die insgesamt mindestens 8 und
  höchstens 20 ECTS-Anrechnungspunkte umfassen.“
* **§ 66 Abs 3 UG (Auszug):** „Im Curriculum kann festgelegt werden, dass vor der vollständigen
  Absolvierung der Studieneingangs- und Orientierungsphase weiterführende Lehrveranstaltungen im
  Ausmaß von bis zu 22 ECTS-Anrechnungspunkten absolviert werden dürfen“
* **§ 66 Abs 4 UG:** „Die Zulassung zum Studium erlischt, wenn die oder der Studierende bei einer
  für sie oder ihn im Rahmen der Studieneingangs- und Orientierungsphase vorgeschriebenen Prüfung
  auch bei der letzten Wiederholung negativ beurteilt wurde.“
* **§ 68 Abs 1 UG (Auszug):** „Die Zulassung zu einem Studium erlischt, wenn die oder der
  Studierende 1. sich vom Studium abmeldet oder 2. die Meldung der Fortsetzung des Studiums
  unterlässt oder 2a. die Mindeststudienleistung gemäß § 59a nicht erbringt oder 3. bei einer für
  ihr oder sein Studium vorgeschriebenen Prüfung auch bei der letzten zulässigen Wiederholung
  negativ beurteilt wurde und diese Prüfung nicht gemäß § 79 Abs. 1 aufgehoben worden ist, […]
  5. im Falle der befristeten Zulassung das Teilstudium im Befristungsausmaß absolviert hat oder 6.
  das Studium durch die positive Beurteilung bei der letzten vorgeschriebenen Prüfung abgeschlossen
  hat oder 7. bei einem Lehramtsstudium in den im Curriculum gekennzeichneten Praktika im Rahmen der
  pädagogisch-praktischen Studien bei der letzten zulässigen Wiederholung negativ beurteilt wurde
  und ein allfälliger Antrag gemäß § 77 Abs. 4 zurück- oder abgewiesen wurde, […] oder 8. aufgrund
  einer Handlung oder von Handlungen, die eine dauerhafte oder schwer wiegende Gefährdung anderer
  Universitätsangehöriger oder Dritter im Rahmen des Studiums darstellt oder darstellen, vom
  Rektorat durch Bescheid vom Studium ausgeschlossen wird, wobei Näheres in der Satzung zu regeln
  ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Vier Semester, nicht zwei Jahre (`beurlaubung_verschiebt_nicht`):** Die Mindeststudienleistung
  von 16 ECTS ist in den ersten vier *nicht beurlaubten* Semestern zu erbringen. Wer ein Semester
  beurlaubt ist, hat dieses Semester nicht „verbraucht“: Ein angehängtes beurlaubtes Semester ändert
  nichts. Der Zeitraum „zwei Jahre“ ist also im Modell nur dann richtig, wenn es keine Beurlaubung
  gibt.
* **Mehr Leistung hilft immer (`erlischt_monoton`):** Hat jemand mit `e'` ECTS die Mindeststudien-
  leistung nicht erbracht, dann auch niemand mit weniger.
* **Anerkennungen zählen nur, wenn die Prüfung in den Semestern abgelegt wurde
  (`anerkennung_ausserhalb_zaehlt_nicht`):** Eine Anerkennung einer früher (etwa an einer anderen
  Universität) abgelegten Prüfung bringt für die Mindeststudienleistung nichts.
* **Erlöschen ohne Mitwirkung (`mindeststudienleistung_loescht`):** Das Erlöschen nach § 68 Abs 1
  Z 2a tritt kraft Gesetzes ein, es braucht keinen Bescheid (siehe § 68 Abs 3, der nur für Z 3, 7
  und Abs 2 eine schriftliche Mitteilung vorsieht).

**Annahmen:** (1) Der Aufrufer zählt die ECTS und die Semester; das Modell prüft nur die Regel.
(2) „Rechtzeitig“ heißt: im Zeitraum bis zum 31. Oktober bzw. 31. März nach dem vierten Semester
(Annahme: das Datum liegt im Zeitraum nach dem Ende des vierten Semesters).

## Nicht modelliert

* @nicht-modelliert 20002128/p54/abs1: Einrichtungsberechtigung der Universitäten und Zuordnung zu den Studiengruppen.
* @nicht-modelliert 20002128/p54/abs2/satz1: Vorgabe für neu einzurichtende Studien.
* @nicht-modelliert 20002128/p54/abs2/satz2: Angabe des Umfangs in ECTS, Formvorschrift für Curricula.
* @nicht-modelliert 20002128/p54/abs3/satz3: Gutachten zur Beschäftigungsfähigkeit; die Ausnahme ist als Eingabe gerechnet.
* @nicht-modelliert 20002128/p54/abs3/satz4: Sonderrahmen für Human- und Zahnmedizin, hier nicht gerechnet.
* @nicht-modelliert 20002128/p54/abs3/satz5: Verweis auf das Berufsrecht.
* @nicht-modelliert 20002128/p54/abs3/satz6: Niedrigere Untergrenze für den Master nach einem Bachelor mit 240 ECTS, hier nicht gerechnet.
* @nicht-modelliert 20002128/p54/abs3/satz7: Sonderregel für das Bachelorstudium Lehramt, hier nicht gerechnet.
* @nicht-modelliert 20002128/p54/abs3/satz8: Untergrenze für den Master Lehramt, hier nicht gerechnet.
* @nicht-modelliert 20002128/p54/abs3/satz9: Berücksichtigung der Schulaufgaben, ohne Kriterium.
* @nicht-modelliert 20002128/p54/abs4: Mindestdauer der Doktoratsstudien, Vorgabe für die Curricula.
* @nicht-modelliert 20002128/p54/abs4a: Dauer und Zwischenabschluss der kombinierten Studien, Vorgabe für die Curricula.
* @nicht-modelliert 20002128/p54/abs5: Aufbau der Lehramtsstudien, Vorgabe für die Curricula.
* @nicht-modelliert 20002128/p54/abs7: Zulässigkeit gemeinsamer Studien ohne Rechtsfolge für Studierende.
* @nicht-modelliert 20002128/p54/abs8: Organisationsvorgabe für Lehramtsangebote.

* Was hier fehlt, steht in eigenen Modulen: §§ 51 bis 53 und 59 in `UG/Studierende.lean`, §§ 60 bis 62 in
  `UG/Zulassung.lean`, §§ 63 und 63a in `UG/Zulassungsvoraussetzungen.lean`, §§ 64 bis 65b in
  `UG/Universitaetsreife.lean`, §§ 59a, 59b, 66, 67 und 68 (Beurlaubung, Mitteilung, Satzung der
  Kunstuniversitäten) in `UG/Beurlaubung.lean`, § 68 Abs 1 Z 3 und Z 7 in `UG/Pruefungen.lean`.
* Befristete Zulassung und Ausschluss nach § 68 Abs 1 Z 8 (Bescheid) sind hier nur als Gründe gezählt.
* Doktoratsstudien (keine ECTS-Angabe nach § 54 Abs 2, keine Mindeststudienleistung).
* Übergangsrecht: Nach § 143 Abs 78 UG sind § 59a, § 59b und § 68 Abs 1 Z 2a nur auf Studierende
  anzuwenden, die ab dem Wintersemester 2022/23 zu einem Bachelor- oder Diplomstudium zugelassen wurden.
  Die Funktionen dieses Moduls setzen eine solche Zulassung voraus; `UG.Beurlaubung.mindestleistungGilt`
  prüft das Studienjahr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 59a, 61, 66, 68 UG | `erlischt_monoton`, `beurlaubung_verschiebt_nicht`, `anerkennung_ausserhalb_zaehlt_nicht`, `mindeststudienleistung_loescht`

namespace AustrianLawLean.UG.Studium

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Datum und Semesterart -/

/-- Ein Kalendertag ohne Jahr. -/
structure Tag where
  monat : Nat
  tag : Nat
  deriving DecidableEq, Repr

/-- Ist `a` nicht später im Jahr als `b`? -/
def Tag.le (a b : Tag) : Bool :=
  decide (a.monat < b.monat ∨ (a.monat = b.monat ∧ a.tag ≤ b.tag))

/-- Wintersemester oder Sommersemester. -/
inductive Semesterart where
  | winter
  | sommer
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Satz 4: Ende der allgemeinen Zulassungsfrist für Bachelor- und Diplomstudien
    (5. September bzw. 5. Februar).
    * @key 20002128/p61/abs1/satz4 -/
def zulassungsfristEnde : Semesterart → Tag
  | .winter => ⟨9, 5⟩
  | .sommer => ⟨2, 5⟩

/-- § 59a Abs 2: Letzter Tag, an dem ECTS für die Mindeststudienleistung nach vier Semestern noch
    erbracht werden können (31. Oktober im Wintersemester, 31. März im Sommersemester). -/
def nachfristEnde : Semesterart → Tag
  | .winter => ⟨10, 31⟩
  | .sommer => ⟨3, 31⟩

/-- § 59a Abs 4: Tag, mit dem die Zulassung erlischt (1. November bzw. 1. April).
    * @key 20002128/p59a/abs4 -/
def erloeschenAm : Semesterart → Tag
  | .winter => ⟨11, 1⟩
  | .sommer => ⟨4, 1⟩

/-- § 59a Abs 2 Satz 1: Eine Leistung ist rechtzeitig, wenn sie spätestens am letzten Tag der
    Nachfrist erbracht wurde (Annahme: das Datum liegt nach dem Ende des vierten Semesters).
    * @key 20002128/p59a/abs2/satz1 -/
def rechtzeitig (s : Semesterart) (t : Tag) : Bool := t.le (nachfristEnde s)

/-! ## ECTS (§ 54 Abs 2 und 3) -/

/-- § 54 Abs 2: Echtstunden je ECTS-Punkt (1 500 Stunden für 60 Punkte). -/
def echtstundenProEcts : Nat := 1500 / 60

/-- Arbeitspensum in Echtstunden für `ects` Anrechnungspunkte (§ 54 Abs 2).
    * @key 20002128/p54/abs2/satz3 -/
def echtstunden (ects : Nat) : Nat := ects * echtstundenProEcts

/-- Studienart, soweit § 54 Abs 3 einen Umfang vorschreibt. -/
inductive Studienart where
  | bachelor
  | master
  deriving DecidableEq, Repr

/-- § 54 Abs 3: Zulässiger Umfang. Bachelor 180, in Ausnahmefällen (Beschäftigungsfähigkeit,
    Gutachten) bis 240; Master mindestens 120. `ausnahme` ist ein Parameter (Gutachten, internationale
    Vergleichbarkeit). Gerechnet ist nur der Regelfall der Sätze 1 und 2; `false` heißt nicht, dass ein Umfang
    verboten ist: Humanmedizin, Lehramt und Master nach einem Bachelor mit 240 ECTS haben eigene Regeln.
    * @key 20002128/p54/abs3/satz1
    * @key 20002128/p54/abs3/satz2 -/
def umfangZulaessig (art : Studienart) (ects : Nat) (ausnahme : Bool) : Bool :=
  match art with
  | .bachelor => decide (ects = 180) || (ausnahme && decide (180 < ects ∧ ects ≤ 240))
  | .master => decide (120 ≤ ects)

/-- Vorgesehene Studiendauer in Semestern: 30 ECTS entsprechen einem Semester (§ 91 Abs 1 Z 1 UG,
    § 18 Abs 5 StudFG). -/
def semesterAusEcts (ects : Nat) : Nat := ects / 30

/-! ## Mindeststudienleistung (§ 59a) -/

/-- Ein Semester im Studium. -/
structure Semester where
  /-- § 59a Abs 3: für das Semester liegt eine Beurlaubung vor. -/
  beurlaubt : Bool := false
  deriving DecidableEq, Repr

/-- § 59a Abs 1 und 3: Zahl der Semester, die in die ersten vier einzurechnen sind (nicht
    beurlaubt).
    * @key 20002128/p59a/abs3 -/
def zaehlendeSemester (l : List Semester) : Nat :=
  (l.filter fun s => !s.beurlaubt).length

/-- Eine Studienleistung für die Mindeststudienleistung. -/
structure Leistung where
  ects : Nat
  /-- Anerkennung nach § 78 (nicht in den Semestern erbrachte Prüfung etc.). -/
  anerkannt : Bool := false
  /-- § 59a Abs 1 Satz 2: Die der Anerkennung zugrunde liegende Leistung wurde in den
      betreffenden Semestern erbracht. -/
  waehrendDerSemester : Bool := true
  /-- § 59a Abs 2: bis zum 31. Oktober bzw. 31. März erbracht. -/
  rechtzeitig : Bool := true
  deriving DecidableEq, Repr

/-- § 59a Abs 1 und 2: Die Leistung zählt, wenn sie rechtzeitig erbracht wurde und, bei einer
    Anerkennung, in den Semestern erbracht wurde.
    * @key 20002128/p59a/abs1/satz2
    * @key 20002128/p59a/abs2/satz2 -/
def Leistung.zaehlt (l : Leistung) : Bool :=
  l.rechtzeitig && (!l.anerkannt || l.waehrendDerSemester)

/-- Summe der anrechenbaren ECTS. -/
def anrechenbareEcts (ls : List Leistung) : Nat :=
  (ls.filter Leistung.zaehlt).foldl (fun a l => a + l.ects) 0

/-- Mindestumfang nach § 59a Abs 1: 16 ECTS. -/
def mindestEcts : Nat := 16

/-- Ausgang der Prüfung der Mindeststudienleistung. -/
inductive MindestStatus where
  /-- Weniger als vier zählende Semester und noch nicht 16 ECTS: offen. -/
  | nochOffen
  /-- Mindestens 16 ECTS erbracht. -/
  | erfuellt
  /-- Nach vier zählenden Semestern weniger als 16 ECTS: Zulassung erlischt (§ 59a Abs 4,
      § 68 Abs 1 Z 2a). -/
  | zulassungErloschen
  /-- § 59a Abs 5: Studierende mit Behinderung (§ 3 BGStG) sind ausgenommen. -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Erlischt die Zulassung nach § 59a Abs 4? Vier zählende Semester sind vorbei und weniger als
    16 ECTS erbracht, keine Behinderung nach Abs 5.
    * @key 20002128/p59a/abs5 -/
def erlischt (semester ects : Nat) (behinderung : Bool) : Bool :=
  !behinderung && decide (4 ≤ semester) && decide (ects < mindestEcts)

/-- § 59a Abs 1 bis 5: Stand der Mindeststudienleistung bei `semester` zählenden Semestern
    (ohne Beurlaubung) und `ects` anrechenbaren ECTS. -/
def mindestStatus (semester ects : Nat) (behinderung : Bool) : MindestStatus :=
  if behinderung then .ausgenommen
  else if mindestEcts ≤ ects then .erfuellt
  else if semester < 4 then .nochOffen
  else .zulassungErloschen

/-- Beispiele: jeder Ausgang kommt vor. Wer in vier Semestern 15 ECTS schafft, verliert die
    Zulassung; mit 16 nicht; nach drei Semestern ist noch alles offen; mit Behinderung gilt die
    Regel nicht. -/
example :
    mindestStatus 4 15 false = .zulassungErloschen ∧
    mindestStatus 4 16 false = .erfuellt ∧
    mindestStatus 3 0 false = .nochOffen ∧
    mindestStatus 4 0 true = .ausgenommen := by
  decide

/-- Die Entscheidungsfunktion `erlischt` stimmt mit `mindestStatus` überein. -/
theorem status_erloschen_iff (n e : Nat) (b : Bool) :
    mindestStatus n e b = .zulassungErloschen ↔ erlischt n e b = true := by
  unfold mindestStatus erlischt mindestEcts
  cases b <;> simp <;> split <;> simp <;> omega

/-- Befund: Mehr ECTS machen das Erlöschen nie wahrscheinlicher. -/
theorem erlischt_monoton (n e e' : Nat) (b : Bool) (h : e ≤ e')
    (h' : erlischt n e' b = true) : erlischt n e b = true := by
  unfold erlischt mindestEcts at *
  cases b <;> simp at * <;> omega

/-- Befund: Ein angehängtes beurlaubtes Semester zählt nicht (§ 59a Abs 3). -/
theorem beurlaubung_verschiebt_nicht (l : List Semester) :
    zaehlendeSemester (l ++ [{ beurlaubt := true }]) = zaehlendeSemester l := by
  simp [zaehlendeSemester]

/-- Ein angehängtes nicht beurlaubtes Semester zählt. -/
theorem semester_zaehlt (l : List Semester) :
    zaehlendeSemester (l ++ [{ beurlaubt := false }]) = zaehlendeSemester l + 1 := by
  simp [zaehlendeSemester]

/-- Befund: Eine Anerkennung zählt für die Mindeststudienleistung nicht, wenn die zugrunde liegende
    Leistung nicht in den Semestern erbracht wurde (§ 59a Abs 1 Satz 2). -/
theorem anerkennung_ausserhalb_zaehlt_nicht (n : Nat) :
    ({ ects := n, anerkannt := true, waehrendDerSemester := false } : Leistung).zaehlt = false := by
  simp [Leistung.zaehlt]

/-- Beispiele: 10 ECTS Prüfungen plus 8 ECTS Anerkennung aus früher erbrachter Leistung ergeben nur
    10 anrechenbare ECTS (Zulassung erlischt nach vier Semestern); 10 plus 6 ECTS aus einer in
    den Semestern erbrachten und dann anerkannten Leistung reichen. Eine zu späte Prüfung zählt
    nicht. -/
example :
    anrechenbareEcts [{ ects := 10 }, { ects := 8, anerkannt := true, waehrendDerSemester := false }]
      = 10 ∧
    anrechenbareEcts [{ ects := 10 }, { ects := 6, anerkannt := true }] = 16 ∧
    anrechenbareEcts [{ ects := 10 }, { ects := 6, rechtzeitig := false }] = 10 ∧
    mindestStatus 4 (anrechenbareEcts [{ ects := 10 }, { ects := 6, anerkannt := true }]) false
      = .erfuellt := by
  decide

/-- Befund: Wer nach vier zählenden Semestern weniger als 16 ECTS hat, verliert die Zulassung zum
    Studium (§ 59a Abs 4, § 68 Abs 1 Z 2a), außer bei Behinderung. -/
theorem mindeststudienleistung_loescht (n e : Nat) (hn : 4 ≤ n) (he : e < 16) :
    mindestStatus n e false = .zulassungErloschen := by
  have h1 : ¬ (mindestEcts ≤ e) := by unfold mindestEcts; omega
  have h2 : ¬ (n < 4) := by omega
  simp [mindestStatus, h1, h2]

/-- Beispiele für die Fristen: Das Erlöschen tritt einen Tag nach Ablauf der Nachfrist ein;
    die Zulassungsfrist für Bachelorstudien endet vor der Nachfrist. -/
example :
    rechtzeitig .winter ⟨10, 31⟩ = true ∧
    rechtzeitig .winter ⟨11, 1⟩ = false ∧
    rechtzeitig .sommer ⟨3, 31⟩ = true ∧
    rechtzeitig .sommer ⟨4, 1⟩ = false ∧
    erloeschenAm .winter = ⟨11, 1⟩ ∧
    (zulassungsfristEnde .winter).le (nachfristEnde .winter) = true := by
  decide

/-! ## Studieneingangs- und Orientierungsphase (§ 66) -/

/-- § 66 Abs 1 Satz 2: Die StEOP umfasst mindestens 8 und höchstens 20 ECTS. Für Tage ab 2028 `offen`
    (§ 143 Abs 41: § 66 tritt mit Ablauf des 31. Dezember 2027 außer Kraft).
    * @key 20002128/p66/abs1/satz2 -/
def steopUmfangZulaessig (tag : Datum) (ects : Nat) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen else Wertung.ofBool (decide (8 ≤ ects ∧ ects ≤ 20))

/-- § 66 Abs 3: Weiterführende Lehrveranstaltungen bis 22 ECTS dürfen vor der vollständigen
    StEOP absolviert werden, wenn das Curriculum das festlegt (anerkannte Leistungen zählen darin
    nicht mit). Für Tage ab 2028 `offen` (§ 143 Abs 41).
    * @key 20002128/p66/abs3 -/
def weiterfuehrendVorSteopZulaessig (tag : Datum) (curriculumErlaubt : Bool) (ects : Nat) : Wertung :=
  if Datum.le ⟨2028, 1, 1⟩ tag then .offen else Wertung.ofBool (curriculumErlaubt && decide (ects ≤ 22))

example :
    steopUmfangZulaessig ⟨2027, 12, 31⟩ 7 = .nein ∧ steopUmfangZulaessig ⟨2027, 12, 31⟩ 8 = .ja ∧
    steopUmfangZulaessig ⟨2027, 12, 31⟩ 20 = .ja ∧ steopUmfangZulaessig ⟨2027, 12, 31⟩ 21 = .nein ∧
    steopUmfangZulaessig ⟨2028, 1, 1⟩ 8 = .offen ∧
    weiterfuehrendVorSteopZulaessig ⟨2027, 12, 31⟩ true 22 = .ja ∧
    weiterfuehrendVorSteopZulaessig ⟨2027, 12, 31⟩ true 23 = .nein ∧
    weiterfuehrendVorSteopZulaessig ⟨2027, 12, 31⟩ false 0 = .nein ∧
    weiterfuehrendVorSteopZulaessig ⟨2028, 1, 1⟩ true 0 = .offen := by
  decide

/-! ## Erlöschen der Zulassung (§ 68) -/

/-- Gründe für das Erlöschen der Zulassung nach § 68 Abs 1 (soweit modelliert). -/
inductive Grund where
  /-- Z 1: Abmeldung vom Studium. -/
  | abmeldung
  /-- Z 2: Meldung der Fortsetzung unterlassen. -/
  | meldungUnterlassen
  /-- Z 2a mit § 59a: Mindeststudienleistung nicht erbracht. -/
  | mindeststudienleistung
  /-- Z 3 mit § 66 Abs 4: Bei der letzten zulässigen Wiederholung einer vorgeschriebenen Prüfung
      (auch in der StEOP) negativ beurteilt. -/
  | letztePruefungNegativ
  /-- Z 5: befristete Zulassung im Befristungsausmaß absolviert. -/
  | befristungAbgelaufen
  /-- Z 6: Studium durch die letzte positive Prüfung abgeschlossen. -/
  | abgeschlossen
  /-- Z 7: Praktikum bei der letzten Wiederholung negativ (ohne erfolgreichen Antrag nach § 77
      Abs 4). -/
  | praktikumNegativ
  /-- Z 8: Ausschluss durch Bescheid des Rektorats. -/
  | ausschluss
  deriving DecidableEq, Repr

/-- Die Lage einer oder eines Studierenden zu den Erlöschensgründen. -/
structure Lage where
  abgemeldet : Bool := false
  meldungUnterlassen : Bool := false
  /-- Zählende Semester (§ 59a Abs 3) und anrechenbare ECTS (§ 59a Abs 1 und 2). -/
  semester : Nat := 0
  ects : Nat := 16
  behinderung : Bool := false
  /-- Bei der letzten zulässigen Wiederholung einer vorgeschriebenen Prüfung negativ, Prüfung nicht
      nach § 79 Abs 1 aufgehoben. -/
  letztePruefungNegativ : Bool := false
  befristetAbsolviert : Bool := false
  abgeschlossen : Bool := false
  praktikumNegativ : Bool := false
  ausgeschlossen : Bool := false
  deriving DecidableEq, Repr

/-- § 68 Abs 1: Erster zutreffender Erlöschensgrund in der Reihenfolge des Gesetzes; `none`, wenn
    keiner der modellierten Gründe vorliegt (das heißt nicht, dass die Zulassung sicher besteht:
    die nicht modellierten Gründe bleiben offen).
    * @key 20002128/p68/abs1/satz1
    * @key 20002128/p68/abs1/z1
    * @key 20002128/p68/abs1/z2
    * @key 20002128/p68/abs1/z2a
    * @key 20002128/p68/abs1/z5
    * @key 20002128/p68/abs1/z6
    * @key 20002128/p68/abs1/z7
    * @key 20002128/p68/abs1/z8 -/
def erloeschensgrund (l : Lage) : Option Grund :=
  if l.abgemeldet then some .abmeldung
  else if l.meldungUnterlassen then some .meldungUnterlassen
  else if erlischt l.semester l.ects l.behinderung then some .mindeststudienleistung
  else if l.letztePruefungNegativ then some .letztePruefungNegativ
  else if l.befristetAbsolviert then some .befristungAbgelaufen
  else if l.abgeschlossen then some .abgeschlossen
  else if l.praktikumNegativ then some .praktikumNegativ
  else if l.ausgeschlossen then some .ausschluss
  else none

/-- Beispiele: jeder Ausgang. Ohne Grund bleibt es bei `none`; vier Semester mit 15 ECTS ist
    der Grund nach Z 2a. -/
example :
    erloeschensgrund {} = none ∧
    erloeschensgrund { abgemeldet := true } = some .abmeldung ∧
    erloeschensgrund { meldungUnterlassen := true } = some .meldungUnterlassen ∧
    erloeschensgrund { semester := 4, ects := 15 } = some .mindeststudienleistung ∧
    erloeschensgrund { letztePruefungNegativ := true } = some .letztePruefungNegativ ∧
    erloeschensgrund { befristetAbsolviert := true } = some .befristungAbgelaufen ∧
    erloeschensgrund { abgeschlossen := true } = some .abgeschlossen ∧
    erloeschensgrund { praktikumNegativ := true } = some .praktikumNegativ ∧
    erloeschensgrund { ausgeschlossen := true } = some .ausschluss ∧
    erloeschensgrund { semester := 4, ects := 15, behinderung := true } = none := by
  decide

/-- Befund: Wer sich abmeldet, verliert die Zulassung, was auch sonst vorliegt. -/
theorem abmeldung_geht_vor (l : Lage) (h : l.abgemeldet = true) :
    erloeschensgrund l = some .abmeldung := by
  simp [erloeschensgrund, h]

end AustrianLawLean.UG.Studium
