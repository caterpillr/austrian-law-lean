import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Studienrechtliche Übergangsregeln (§ 124 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 124 (`NOR40232394`).

Zitate:
* **§ 124 UG:**
  * § 124 Abs 1 Satz 1: „Die an den Universitäten am 1. Oktober 2003 eingerichteten Diplom-, Bakkalaureats-, Magister- und Doktoratsstudien bleiben an diesen Universitäten, solange keine entgegenstehenden Entscheidungen gemäß § 54 dieses Bundesgesetzes getroffen werden, weiterhin eingerichtet.“
  * § 124 Abs 1 Satz 2: „Auf diese Studien sind die jeweiligen Studienpläne in der am 1. Oktober 2003 geltenden Fassung weiterhin anzuwenden und diese Studienpläne dürfen gemäß § 25 Abs. 1 Z 10 auch abgeändert werden.“
  * § 124 Abs 1 Satz 3: „An Absolventinnen und Absolventen dieser Diplomstudien sowie dieser Bakkalaureats- oder Magisterstudien sind jeweils jene akademischen Grade zu verleihen, die am 1. Oktober 2003 für die jeweiligen Studien vorgesehen sind.“
  * § 124 Abs 1 Satz 4: „§ 80 bis § 80b UniStG sind sinngemäß anzuwenden.“
  * § 124 Abs 1 Satz 5: „Werden an Stelle bestehender Studien gemäß § 54 Abs. 1 Bakkalaureats-, Magister- oder Doktoratsstudien eingerichtet, so sind in den Curricula den § 80 Abs. 2 und § 80a Abs. 2 UniStG entsprechende Übergangsbestimmungen vorzusehen.“
  * § 124 Abs 1a Satz 1: „Für angebotene Diplomstudien sind die in Anlage 1 zum UniStG vorgesehenen akademischen Grade zu verleihen.“
  * § 124 Abs 1a Satz 2: „Der Umfang dieser Diplomstudien richtet sich ebenfalls nach Anlage 1 zum UniStG.“
  * § 124 Abs 2: „Die Studienkommissionen haben bis zum 1. Juli 2003 allen gemäß UniStG erlassenen Studienplänen ECTS-Anrechnungspunkte im Sinne des § 13 Abs. 4 Z 9 und § 19 Abs. 4 UniStG zuzuteilen.“
  * § 124 Abs 3 Satz 1: „Die an den Universitäten am 31. Dezember 2003 gemäß UniStG eingerichteten Universitätslehrgänge und Vorbereitungslehrgänge bleiben an den Universitäten weiterhin eingerichtet.“
  * § 124 Abs 3 Satz 2: „Auf diese Studien sind die jeweiligen Studienpläne in der am 31. Dezember 2003 geltenden Fassung weiterhin anzuwenden.“
  * § 124 Abs 4 Satz 1: „§ 77 ist ab dem 1. Oktober 2003 anzuwenden.“
  * § 124 Abs 4 Satz 2: „Für die Wiederholung von Prüfungen, die vor dem 1. Oktober 2003 negativ beurteilt wurden, ist statt § 77 dieses Bundesgesetzes der § 58 Abs. 1 bis Abs. 6 UniStG, in der zuletzt geltenden Fassung, anzuwenden.“
  * § 124 Abs 6: „Auf Anträge gemäß den §§ 27 und 28 UniStG, die vor dem 1. Jänner 2004 anhängig gemacht wurden, sind die §§ 27 und 28 UniStG, in der zuletzt geltenden Fassung, anzuwenden.“
  * § 124 Abs 6a Satz 1: „Außeruniversitäre Bildungseinrichtungen, auf die zum Zeitpunkt des Inkrafttretens der Änderung des Universitätsgesetzes 2002 durch das Bundesgesetz BGBl. I Nr. 81/2009 eine Verordnung gemäß §§ 27 und 28 UniStG anzuwenden ist und die im Jahr 2009 diesen Lehrgang anbieten, haben bis zum 30. Juni 2010 das Recht auf Antragstellung um Verlängerung der Gültigkeitsdauer dieser Verordnung.“
  * § 124 Abs 6a Satz 2: „Die Verordnungen sind bis längstens 31. Dezember 2012 zu befristen.“
  * § 124 Abs 7 Satz 1: „Auf jene Nostrifizierungsverfahren, die an den Universitäten gemäß § 6 Z 16 bis 21 vor dem 1. August 1998 anhängig gemacht wurden, ist statt § 90 dieses Bundesgesetzes § 49 KHStG anzuwenden.“
  * § 124 Abs 7 Satz 2: „Auf jene Nostrifizierungsverfahren, die an den Universitäten gemäß § 6 Z 1 bis 15 vor dem 1. August 1997 anhängig gemacht wurden, ist statt § 90 dieses Bundesgesetzes § 40 AHStG anzuwenden.“
  * § 124 Abs 7 Satz 3: „Auf jene Nostrifizierungsverfahren, die an den Universitäten bis zum 31. Dezember 2003 anhängig gemacht werden, sind statt § 90 dieses Bundesgesetzes die §§ 70 bis 73 UniStG anzuwenden.“
  * § 124 Abs 8: „Auf ordentliche Studierende, die an den Universitäten vor dem 1. Jänner 2004 zu einem individuellen Diplomstudium zugelassen wurden, ist § 17 UniStG weiterhin anzuwenden.“
  * § 124 Abs 9: „§ 64 Abs. 1 Z 6 und § 78 Abs. 1 sind nur für jene Lehrgänge universitären Charakters anzuwenden, denen die Berechtigung zur Bezeichnung nach dem 1. September 2001 verliehen wurde.“
  * § 124 Abs 10: „Bisherige Bakkalaureatsstudien und Magisterstudien gelten als Bachelorstudien und Masterstudien gemäß § 51 Abs. 2 Z 4 und 5, bisherige Bakkalaureatsarbeiten und Magisterarbeiten gelten als Bachelorarbeiten und Masterarbeiten gemäß § 51 Abs. 2 Z 7 bis 8.“
  * § 124 Abs 11: „Bis zur Änderung der akademischen Grade aufgrund des § 51 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 74/2006 in den betreffenden Curricula sind die bisherigen akademischen Grade weiter zu verleihen.“
  * § 124 Abs 12 Satz 1: „Absolventinnen und Absolventen, die vor In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 74/2006 das Studium begonnen haben, sind jene akademischen Grade zu verleihen, die zum Zeitpunkt des In-Kraft-Tretens des Bundesgesetzes BGBl. I Nr. 74/2006 für dieses Studium vorgesehen sind.“
  * § 124 Abs 12 Satz 2: „Über Antrag sind anstelle dieser akademischen Grade die akademischen Grade … Bachelor ... … , oder … Master ... … , jeweils mit dem im Curriculum festgelegten Zusatz zu verleihen, wenn diese akademischen Grade in den Curricula festgelegt sind.“
  * § 124 Abs 13 Satz 1: „Absolventinnen und Absolventen, die vor In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 74/2006 aufgrund eines abgeschlossenen Bakkalaureats- oder Magisterstudiums das Recht zur Führung eines akademischen Grades … Bakkalaurea/Bakkalaureus ... … , oder … Magistra/Magister ... … , jeweils mit einem Zusatz, sowie … Diplom-Ingenieurin/Diplom-Ingenieur … , erworben haben, sind berechtigt, anstelle dieser akademischen Grade die akademischen Grade … Bachelor … oder … Master … , jeweils mit dem im Curriculum festgelegten Zusatz zu führen, wenn diese akademischen Grade in den Curricula festgelegt sind.“
  * § 124 Abs 13 Satz 2: „Auf Antrag hat die Universität, die den akademischen Grad verliehen hat, darüber eine Bestätigung auszustellen.“
  * § 124 Abs 14: „Auf Anträge auf Anerkennung von Dissertationen gemäß § 85, die vor dem In-Kraft-Treten des § 85 in der Fassung des Bundesgesetzes BGBl. I Nr. 74/2006 anhängig gemacht wurden, ist § 85 in der bis dahin geltenden Fassung anzuwenden.“
  * § 124 Abs 15 Satz 1: „Ordentliche Studierende, die Doktoratsstudien betreiben, welche mit einem Arbeitsaufwand von mindestens 120 ECTS-Anrechnungspunkten vor dem Inkrafttreten des § 54 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 74/2006 eingerichtet wurden, sind berechtigt, diese Studien bis längstens 30. November 2017 nach diesen Vorschriften abzuschließen.“
  * § 124 Abs 15 Satz 2: „Ab dem Studienjahr 2009/10 darf eine Zulassung zu einem Doktoratsstudium, dessen Mindeststudiendauer weniger als drei Jahre beträgt, nicht mehr erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 124 in der Fassung vom 31. Dezember 2026. Er betrifft Studien, die 2003 eingerichtet waren, sowie die Umstellung auf Bachelor und Master mit BGBl. I Nr. 74/2006 (§ 124 Abs 10 bis 15). Für heutige Absolventinnen und Absolventen wirken vor allem Abs 10, 12 und 13; Abs 15 Satz 2 gilt für jede Zulassung zu einem Doktoratsstudium seit dem Studienjahr 2009/10. Ob das Studium vor dem Inkrafttreten von BGBl. I Nr. 74/2006 begonnen oder der Grad davor erworben wurde, ist Eingabe.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz (‚UG §124‘ und ‚UG 2002 §124‘, kein Treffer), VwGH und VfGH (‚UniversitätsG 2002 §124‘). Nur die Rechtssätze wurden gelesen.

* § 124 Abs 10, VwGH Ro 2016/10/0039 (`ECLI:AT:VWGH:2017:RO2016100039.J01`, 2017-05-23): Ob »dieses Studium« vorliegt, ist im materiellen Sinn zu verstehen; gleich sind Diplomstudium einerseits und Bachelor- und Masterstudium andererseits. Der Rechtssatz betrifft § 63 Abs 7.
* § 124 Abs 1a, VwGH Ro 2017/10/0041 (`ECLI:AT:VWGH:2018:RO2017100041.J01`): Für angebotene Diplomstudien ist Anlage 1 zum UniStG 1997 maßgeblich.
* § 124 Abs 1 und 15, VwGH 2011/10/0057 (`ECLI:AT:VWGH:2012:2011100057.X03`): Das Doktoratsstudium neu tritt nach der Übergangsfrist an die Stelle des alten.

## Spannungen

## Befunde

**Annahmen:** Zeitliche Angaben nach dem Text. Die Grade selbst stehen in den Curricula.

## Nicht modelliert

* @nicht-modelliert 20002128/p124/abs1/satz2: Weiteranwendung der Studienpläne von 2003 samt Änderbarkeit, ohne eigene Voraussetzung.
* @nicht-modelliert 20002128/p124/abs1/satz3: Die Grade ergeben sich aus den Studienvorschriften vom 1. Oktober 2003, die nicht im Bestand sind.
* @nicht-modelliert 20002128/p124/abs1/satz4: Sinngemäße Anwendung der §§ 80 bis 80b UniStG (Verweis auf nicht geführtes Recht).
* @nicht-modelliert 20002128/p124/abs1/satz5: Vorgabe für Curricula.
* @nicht-modelliert 20002128/p124/abs1a/satz1: Grade nach Anlage 1 zum UniStG, die nicht im Bestand ist.
* @nicht-modelliert 20002128/p124/abs1a/satz2: Umfang nach Anlage 1 zum UniStG.
* @nicht-modelliert 20002128/p124/abs2: ECTS-Zuteilung bis 1. Juli 2003, erledigt.
* @nicht-modelliert 20002128/p124/abs3/satz1: Lehrgänge von 2003 bleiben eingerichtet, ohne Voraussetzung.
* @nicht-modelliert 20002128/p124/abs3/satz2: Studienpläne von 2003 gelten dafür weiter.
* @nicht-modelliert 20002128/p124/abs4/satz3: Anmerkung zur Aufhebung des Abs 5.
* @nicht-modelliert 20002128/p124/abs6: Anträge vor 2004, erledigt.
* @nicht-modelliert 20002128/p124/abs6a/satz1: Antrag bis 30. Juni 2010, abgelaufen.
* @nicht-modelliert 20002128/p124/abs6a/satz2: Befristung bis Ende 2012, abgelaufen.
* @nicht-modelliert 20002128/p124/abs7/satz1: Nostrifizierungsverfahren vor August 1998, erledigt.
* @nicht-modelliert 20002128/p124/abs7/satz2: Nostrifizierungsverfahren vor August 1997, erledigt.
* @nicht-modelliert 20002128/p124/abs7/satz3: Verfahren bis Ende 2003, erledigt.
* @nicht-modelliert 20002128/p124/abs8: Individuelle Diplomstudien vor 2004: Verweis auf § 17 UniStG.
* @nicht-modelliert 20002128/p124/abs9: Bezeichnung von Lehrgängen ab September 2001, Verweis auf aufgehobenes Recht.
* @nicht-modelliert 20002128/p124/abs11: Alte Grade bis zur Änderung der Curricula, durch Änderung erledigt.
* @nicht-modelliert 20002128/p124/abs14: Anträge auf Anerkennung von Dissertationen vor der Novelle 2006, erledigt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 124 UG: Bakkalaureat und Magister gleich Bachelor und Master, Führung und Verleihung alter Grade, alte Doktoratsstudien, Zulassungssperre für kurze Doktoratsstudien | `uni_uebergang_studien_grade`, `uni_uebergang_studien_doktorat`

set_option autoImplicit false

namespace AustrianLawLean.UG.UebergangStudien

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 124 Abs 1 Satz 1: Bleibt ein am 1. Oktober 2003 an der Universität eingerichtetes Diplom-, Bakkalaureats-, Magister- oder
    Doktoratsstudium eingerichtet? Ja, solange keine entgegenstehende Entscheidung nach § 54 getroffen ist.
    * @key 20002128/p124/abs1/satz1 -/
def bleibtEingerichtet (am1Oktober2003Eingerichtet entgegenstehendeEntscheidung : Bool) : Wertung :=
  if am1Oktober2003Eingerichtet && !entgegenstehendeEntscheidung then .ja else .offen

/-- Welche Wiederholungsregel gilt? -/
inductive Wiederholungsrecht where
  /-- § 58 Abs 1 bis 6 UniStG in der zuletzt geltenden Fassung. -/
  | unistg58
  /-- § 77 UG. -/
  | ug77
  deriving DecidableEq, Repr

/-- § 124 Abs 4: Nach welcher Regel wird eine negativ beurteilte Prüfung wiederholt? § 77 gilt ab 1. Oktober 2003; für vor
    diesem Tag negativ beurteilte Prüfungen gilt § 58 UniStG.
    * @key 20002128/p124/abs4/satz1
    * @key 20002128/p124/abs4/satz2 -/
def wiederholungsrecht (negativBeurteiltAm : Datum) : Wiederholungsrecht :=
  if negativBeurteiltAm.lt ⟨2003, 10, 1⟩ then .unistg58 else .ug77

/-- Die früheren Bezeichnungen aus § 124 Abs 10. -/
inductive AlteArt where
  | bakkalaureatsstudium
  | magisterstudium
  | bakkalaureatsarbeit
  | magisterarbeit
  | diplomstudium
  deriving DecidableEq, Repr

/-- Die neuen Bezeichnungen. -/
inductive NeueArt where
  | bachelorstudium
  | masterstudium
  | bachelorarbeit
  | masterarbeit
  deriving DecidableEq, Repr

/-- § 124 Abs 10: Als was gilt das bisherige Studium oder die Arbeit? Bakkalaureat als Bachelor, Magister als Master. Das
    Diplomstudium nennt der Satz nicht (`none`).
    * @key 20002128/p124/abs10 -/
def giltAls : AlteArt → Option NeueArt
  | .bakkalaureatsstudium => some .bachelorstudium
  | .magisterstudium => some .masterstudium
  | .bakkalaureatsarbeit => some .bachelorarbeit
  | .magisterarbeit => some .masterarbeit
  | .diplomstudium => none

/-- Welcher Grad wird verliehen? -/
inductive Grad where
  /-- Der für das Studium beim Inkrafttreten der Novelle 2006 vorgesehene (Bakkalaureus, Magistra und so weiter). -/
  | alterGrad
  /-- Bachelor oder Master mit dem Zusatz des Curriculums. -/
  | bachelorOderMaster
  deriving DecidableEq, Repr

/-- § 124 Abs 12: Welchen Grad erhält, wer das Studium vor dem Inkrafttreten von BGBl. I Nr. 74/2006 begonnen hat? Den damals
    vorgesehenen; auf Antrag stattdessen Bachelor oder Master, wenn das Curriculum diese Grade festlegt. Wer später begonnen
    hat, fällt nicht darunter (`none`).
    * @key 20002128/p124/abs12/satz1
    * @key 20002128/p124/abs12/satz2 -/
def verleihung (begonnenVorNovelle2006 antrag curriculumLegtBachelorMasterFest : Bool) : Option Grad :=
  if !begonnenVorNovelle2006 then none
  else some (if antrag && curriculumLegtBachelorMasterFest then .bachelorOderMaster else .alterGrad)

/-- Aus welchem Studium stammt der Grad? -/
inductive Herkunft where
  | bakkalaureatsstudium
  | magisterstudium
  | diplomstudium
  deriving DecidableEq, Repr

/-- § 124 Abs 13 Satz 1: Darf statt Bakkalaureus, Magistra oder Diplom-Ingenieurin der Bachelor oder Master geführt werden?
    Ja, wenn der Grad vor dem Inkrafttreten von BGBl. I Nr. 74/2006 durch ein abgeschlossenes Bakkalaureats- oder
    Magisterstudium erworben wurde und das Curriculum die neuen Grade festlegt. Für ein Diplomstudium sagt der Satz nichts.
    * @key 20002128/p124/abs13/satz1 -/
def neuenGradFuehren (erworbenVorNovelle2006 : Bool) (h : Herkunft) (curriculumLegtFest : Bool) : Wertung :=
  if erworbenVorNovelle2006 && h != .diplomstudium && curriculumLegtFest then .ja else .offen

/-- § 124 Abs 13 Satz 2: Muss die Universität, die den Grad verliehen hat, eine Bestätigung ausstellen? Ja, auf Antrag, wenn
    die Berechtigung besteht.
    * @key 20002128/p124/abs13/satz2 -/
def bestaetigungAusstellen (antrag : Bool) (berechtigt : Wertung) (verleihendeUniversitaet : Bool) : Wertung :=
  if antrag && berechtigt == .ja && verleihendeUniversitaet then .ja else .offen

/-- § 124 Abs 15 Satz 1: Konnten ordentliche Studierende ein vor BGBl. I Nr. 74/2006 eingerichtetes Doktoratsstudium mit
    mindestens 120 ECTS nach den alten Vorschriften am Tag `abschluss` noch abschließen? Bis 30. November 2017 ja, danach nein.
    * @key 20002128/p124/abs15/satz1 -/
def altesDoktoratAbschliessbar (ordentlich : Bool) (ects : Nat) (vorNovelle2006Eingerichtet : Bool) (abschluss : Datum) :
    Wertung :=
  if ordentlich && vorNovelle2006Eingerichtet && decide (120 ≤ ects) then
    Wertung.ofBool (abschluss.le ⟨2017, 11, 30⟩)
  else .offen

/-- § 124 Abs 15 Satz 2: Ist ab dem Studienjahr 2009/10 die Zulassung zu einem Doktoratsstudium mit dieser Mindeststudiendauer
    zulässig? Unter drei Jahren nein. Ab drei Jahren entscheiden die Zulassungsvoraussetzungen (`offen`).
    * @key 20002128/p124/abs15/satz2 -/
def zulassungDoktoratKurzeDauer (mindestdauerMonate : Nat) (zulassung : Datum) : Wertung :=
  if Datum.le ⟨2009, 10, 1⟩ zulassung && decide (mindestdauerMonate < 36) then .nein else .offen

/-- **Gleichstellung, Verleihung und Führung.** -/
theorem uni_uebergang_studien_grade :
    bleibtEingerichtet true false = .ja ∧ bleibtEingerichtet true true = .offen ∧ bleibtEingerichtet false false = .offen ∧
    wiederholungsrecht ⟨2003, 9, 30⟩ = .unistg58 ∧ wiederholungsrecht ⟨2003, 10, 1⟩ = .ug77 ∧
    giltAls .bakkalaureatsstudium = some .bachelorstudium ∧ giltAls .magisterstudium = some .masterstudium ∧
    giltAls .bakkalaureatsarbeit = some .bachelorarbeit ∧ giltAls .magisterarbeit = some .masterarbeit ∧
    giltAls .diplomstudium = none ∧ verleihung true false true = some .alterGrad ∧
    verleihung true true true = some .bachelorOderMaster ∧ verleihung true true false = some .alterGrad ∧
    verleihung false true true = none ∧ neuenGradFuehren true .magisterstudium true = .ja ∧
    neuenGradFuehren true .bakkalaureatsstudium true = .ja ∧ neuenGradFuehren true .diplomstudium true = .offen ∧
    neuenGradFuehren false .magisterstudium true = .offen ∧ neuenGradFuehren true .magisterstudium false = .offen ∧
    bestaetigungAusstellen true .ja true = .ja ∧ bestaetigungAusstellen false .ja true = .offen ∧
    bestaetigungAusstellen true .offen true = .offen ∧ bestaetigungAusstellen true .ja false = .offen := by decide

/-- **Doktoratsstudien.** -/
theorem uni_uebergang_studien_doktorat :
    altesDoktoratAbschliessbar true 120 true ⟨2017, 11, 30⟩ = .ja ∧
    altesDoktoratAbschliessbar true 120 true ⟨2017, 12, 1⟩ = .nein ∧
    altesDoktoratAbschliessbar true 119 true ⟨2017, 1, 1⟩ = .offen ∧
    altesDoktoratAbschliessbar false 120 true ⟨2017, 1, 1⟩ = .offen ∧
    altesDoktoratAbschliessbar true 120 false ⟨2017, 1, 1⟩ = .offen ∧
    zulassungDoktoratKurzeDauer 35 ⟨2009, 10, 1⟩ = .nein ∧ zulassungDoktoratKurzeDauer 36 ⟨2027, 3, 1⟩ = .offen ∧
    zulassungDoktoratKurzeDauer 24 ⟨2009, 9, 30⟩ = .offen := by decide +kernel

end AustrianLawLean.UG.UebergangStudien
