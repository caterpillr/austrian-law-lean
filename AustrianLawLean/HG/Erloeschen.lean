import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.HG.Fristen
import AustrianLawLean.HG.Zulassung
import AustrianLawLean.UG.Studium

/-!
# Hochschulgesetz 2005: Erlöschen der Zulassung, Mindeststudienleistung, Meldung der Fortsetzung (§§ 44, 55, 59, 63a HG)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 44 (`NOR40232442`, in Kraft seit 1. 10. 2021), § 55 (`NOR40270677`, seit 1. 9. 2025),
§ 25 (`NOR40237271`), § 59 (`NOR40282030`, seit 3. 12. 2026), § 63a (`NOR40261656`, seit 1. 5. 2024), § 80 (`NOR40282034`,
Abs 20 Z 6).

Zitate:
* **§ 59 Abs 1 HG (Auszug):** „Die Zulassung zu einem Studium erlischt, wenn die oder der Studierende 1. sich vom
  Studium abmeldet oder 2. die Meldung der Fortsetzung des Studiums unterlässt oder 2a. die Mindeststudienleistungen
  gemäß § 63a nicht erbringt oder 3. bei einer für ihr oder sein Studium vorgeschriebenen Prüfung auch bei der
  letzten zulässigen Wiederholung negativ beurteilt wurde und diese Prüfung nicht gemäß § 44 Abs. 1 aufgehoben
  worden ist“ und „5. im Falle der befristeten Zulassung das Teilstudium im Befristungsausmaß absolviert hat oder
  6. das Studium durch die positive Beurteilung bei der letzten vorgeschriebenen Prüfung abgeschlossen hat oder 7.
  bei einem Lehramtsstudium in den im Curriculum gekennzeichneten Praktika im Rahmen der pädagogisch-praktischen
  Studien bei der letzten zulässigen Wiederholung negativ beurteilt wurde und ein allfälliger Antrag gemäß § 43a
  Abs. 4 zurück- oder abgewiesen wurde, wobei ein Verweis von der Praxisschule einer negativen Beurteilung
  gleichzuhalten ist, oder 8. aufgrund einer Handlung oder von Handlungen, die eine dauerhafte oder schwer wiegende
  Gefährdung anderer Angehöriger der Pädagogischen Hochschule oder Dritter im Rahmen des Studiums darstellt oder
  darstellen, vom Rektorat durch Bescheid vom Studium ausgeschlossen wird, wobei Näheres in der Satzung zu regeln
  ist, oder 9. im Bachelorstudium für die Sekundarstufe (Berufsbildung) mit den Fachbereichen der dualen
  Berufsausbildung sowie Technik und Gewerbe, dem Fachbereich Erziehung, Bildungs- und Entwicklungsbegleitung, dem
  Fachbereich Soziales oder in facheinschlägige Studien ergänzenden Studien aus dem Dienstverhältnis als Lehrerin
  oder Lehrer ausscheidet mit Ausnahme des Falls der Beendigung eines auf bestimmte Zeit eingegangenen
  Dienstverhältnisses durch Zeitablauf; die Zulassung erlischt mit Ende des Semesters des Ausscheidens, bei
  vorzeitiger Auflösung gemäß § 34 Abs. 3 des Vertragsbedienstetengesetzes 1948 jedoch mit dem Zeitpunkt der
  Auflösung.“
* **§ 59 Abs 3 HG:** „Das Erlöschen der Zulassung ist in den Fällen des Abs. 1 Z 3, 4, 7 und 9 sowie Abs. 2 der
  oder dem betroffenen Studierenden schriftlich mitzuteilen. Das Rektorat hat auf Antrag der oder des Studierenden
  einen Feststellungsbescheid zu erlassen.“
* **§ 63a Abs 1 HG:** „In Bachelorstudien sind die Studierenden verpflichtet, in jedem Studium, zu dem eine
  Zulassung besteht, in den ersten vier Semestern insgesamt eine Studienleistung im Umfang von mindestens 16
  ECTS-Anrechnungspunkten zu absolvieren. Anerkennungen gemäß § 56 sind nur dann auf die Mindeststudienleistung
  anzurechnen, wenn die der Anerkennung zugrundeliegende Prüfung, andere Studienleistung, Tätigkeit und Kompetenz
  während der betreffenden Semester erbracht wurde.“
* **§ 63a Abs 2 HG:** „ECTS-Anrechnungspunkte für das Erreichen der Mindeststudienleistung können im Wintersemester
  bis zum 31. Oktober und im Sommersemester bis zum 31. März erbracht werden. Für die Berechnung der Zahl der
  ECTS-Anrechnungspunkte ist der Zeitpunkt der Absolvierung der Leistung maßgeblich.“
* **§ 63a Abs 3 HG:** „Semester, für die eine Beurlaubung vorliegt, sind in die in Abs. 1 festgelegten vier Semester
  nicht einzurechnen.“
* **§ 63a Abs 5 HG:** „Diese Bestimmung gilt nicht für Studierende mit einer Behinderung gemäß § 3 BGStG.“
* **§ 55 Abs 1 Satz 2 HG:** „Dies ist der Zeitraum, in dem die Studierenden der Pädagogischen Hochschule, an der eine
  Zulassung zum Studium besteht, mit Ausnahme des ersten Semesters, die Meldung der Fortsetzung ihres Studiums
  vorzunehmen und bei Bestehen einer Studienbeitragspflicht den Studienbeitrag zu entrichten haben.“
* **§ 55 Abs 2 HG:** „Die Meldung der Fortsetzung des Studiums ist unwirksam, solange die Studierendenbeiträge samt
  allfälliger Sonderbeiträge nach den Bestimmungen des HSG 2014 und die allfälligen Studienbeiträge nicht
  eingelangt sind.“
* **§ 44 Abs 1 HG:** „Gegen die Beurteilung einer Prüfung ist kein Rechtsmittel zulässig. Wenn die Durchführung einer
  negativ beurteilten Prüfung einen schweren Mangel aufweist, hat das für die studienrechtlichen Angelegenheiten
  zuständige Organ diese Prüfung auf Antrag der oder des Studierenden bzw. einer Person, deren Zulassung gemäß § 59
  Abs. 1 Z 3 erloschen ist, mit Bescheid aufzuheben. Der Antrag ist innerhalb von vier Wochen ab der Bekanntgabe der
  Beurteilung einzubringen und der schwere Mangel ist glaubhaft zu machen. Der Antritt zu einer Prüfung, die
  aufgehoben wurde, ist nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (`ris.py judikatur`, 13. 12. 2026): „HG 2005 §59“, „HG §59“ und „Hochschulgesetz 2005 §59“ beim
Verwaltungsgerichtshof, „HG §59“ beim Verfassungsgerichtshof: jeweils 0 Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **Hochschule und Universität rechnen (für ab WS 2022/23 Zugelassene) die Mindeststudienleistung gleich
  (`erloeschenMindest_wie_ug`):** Für jede Zahl von Semestern und ECTS-Punkten und jede entschiedene Angabe zur
  Behinderung kommt die Entscheidungsfunktion zu § 63a HG zum selben Ergebnis wie die zu § 59a UG
  (`UG.Studium.erlischt`). Nicht verglichen sind die Frist, die Zählung der Anerkennungen und das Übergangsrecht des UG
  (§ 143 Abs 78 UG, siehe `UG/Studium.lean`).
* **Feststehend schlägt offen (`erloeschenMindest_nein_ohne_pflicht`):** Hat jemand vier zählende Semester noch
  nicht hinter sich oder mindestens 16 ECTS, so ist das Erlöschen „nein“, auch wenn offen ist, ob eine Behinderung
  nach § 3 BGStG vorliegt.
* **Mehr Leistung hilft immer (`erloeschenMindest_monoton_ects`).**
* **Aufgehobene Prüfung, kein Erlöschen (`z3_aufgehoben_kein_erloeschen`, ausgewiesen):** Wurde die negativ beurteilte letzte
  Wiederholung nach § 44 Abs 1 aufgehoben, tritt Z 3 nicht ein, und der Antrag darf vier Wochen nach der
  Bekanntgabe gestellt werden (`beispiel_aufhebungsfrist`).
* **Die Meldung der Fortsetzung zählt erst mit dem Eingang der Beiträge
  (`rechtzeitig_gdw_beide`):** Sie steht genau dann als rechtzeitig fest, wenn Meldung und Beiträge bis zum 31. Oktober bzw.
  31. März eingelangt sind (Lesart, siehe unten).
* **Die Mitteilung ist nur für Z 3, 7 und 9 angeordnet (`mitteilungspflichtig`):** Zu Z 1, 2, 2a, 5, 6 und 8 schweigt
  § 59 Abs 3 Satz 1; das Modell sagt dort „nicht geregelt“ (`none`), nicht „keine Mitteilung“. Die oder der Studierende kann
  einen Feststellungsbescheid beantragen (Abs 3 Satz 2).

## Lesarten

* **Die Frist für die Mindeststudienleistung (§ 63a Abs 2):** Das Gesetz nennt „im Wintersemester bis zum 31.
  Oktober und im Sommersemester bis zum 31. März“. Das Modell liest das so, dass die Frist an das Semester
  anschließt, das auf das vierte zählende Semester folgt (`nachfristEnde` aus `HG/Fristen.lean`); das entspricht dem
  Erlöschen am 1. November bzw. 1. April nach Abs 4 und der Lesart des Moduls `UG/Studium.lean`. `erloeschenStichtag` leitet
  dieses Semester selbst aus dem Zulassungssemester und den Beurlaubungen ab (`nachfristSemester`), damit Stichtag und
  Semesterzahl nicht auseinanderlaufen. Die Beurlaubung eines Semesters nach dem vierten zählenden ändert daran nichts.
* **Wirksamkeit der Meldung der Fortsetzung (§ 55):** § 55 Abs 2 sagt nur, dass die Meldung „unwirksam“ ist, solange
  die Beiträge nicht eingelangt sind. Dass sie mit dem späteren der beiden Tage wirksam wird und dass der 31.
  Oktober bzw. 31. März dafür der letzte rechtzeitige Tag ist, ist eine Lesart (`wirksamAb`). Die Gegenlesart, nach der die
  Meldung nach Eingang der Beiträge auf den Tag ihrer Abgabe zurückwirkt, ergäbe in manchen Fällen „rechtzeitig“
  (`lesart_rueckwirkung_unterschied`).
* **Frist des § 44 Abs 1 Satz 3:** Das Gesetz verweist nicht ausdrücklich auf § 32 AVG, ordnet aber in § 25 Abs 1 HG (`NOR40237271`) an:
  „Für Verfahren der Organe der Pädagogischen Hochschule auf Grund dieses Bundesgesetzes ist das AVG anzuwenden.“ Das Modell wendet die AVG-Regeln für
  Fristen nach Wochen an, einschließlich der Verschiebung nach § 33 Abs 2 AVG (Anwendung). Ob die Postlaufregel
  des § 33 Abs 3 AVG gilt, ist nicht modelliert.
* **Stichtage an freien Tagen:** Ob ein Stichtag der §§ 55 und 63a, der auf einen Samstag, Sonntag oder Feiertag fällt,
  nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht. Die Meldung der Fortsetzung
  (`fortsetzungRechtzeitig`) und das Erlöschen nach Z 2a (`erloeschenStichtag`) bleiben in dieser Spanne `offen`.
* **Behinderung nach § 3 BGStG (§ 63a Abs 5):** Ob eine Behinderung im Sinn des § 3 BGStG vorliegt, ist als
  `Wertung` Eingabe des Aufrufers.

## Geltung des Ausscheidens aus dem Dienst (§ 59 Abs 1 Z 9)

`gruende` rechnet Z 9 in der Fassung BGBl. I Nr. 105/2026 (seit 3. Dezember 2026, § 80 Abs 27 HG): jedes Ausscheiden
außer durch Zeitablauf. Vor diesem Tag erlosch die Zulassung nur bei Entlassung oder Kündigung durch den Dienstgeber;
für solche Fälle ist das Feld `ausgeschieden` nach `HG.Beurlaubung.ausscheidenLoescht` zu setzen. Auch die Regel zum
Zeitpunkt (Ende des Semesters, `erloeschenZ9`) steht erst seit diesem Tag im Gesetz.

## Nicht modelliert

* Die Ausnahme des ersten Semesters von der Meldung der Fortsetzung (§ 55 Abs 1 Satz 2: ‚mit Ausnahme des ersten
  Semesters‘): `fortsetzungRechtzeitig` gilt erst ab dem zweiten Semester.
* Die Zahl der zulässigen Wiederholungen von Prüfungen und die Voraussetzungen der Aufhebung einer Prüfung
  (schwerer Mangel, glaubhaft gemacht), die Verfahren zum Antrag nach § 43a Abs 4 und der Ausschluss nach Z 8
  (Bescheid des Rektorats, Satzung).
* Das Erlöschen nach Abs 2 (gemeinsam eingerichtete Studien, § 68 Abs 2 UG).
* Beginn und Ende der Semester selbst; deshalb ist bei Z 9 das Ende des Semesters eine Eingabe.
* Die Beurlaubung (Gründe, Antrag), das Ausmaß der Studienbeitragspflicht und die Studierendenbeiträge.
* Die Ausnahmen für Doktoratsstudien und andere Studienarten: § 63a gilt für Bachelorstudien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 55, 59, 63a HG | `erloeschenMindest_wie_ug`, `erloeschenMindest_nein_ohne_pflicht`, `erloeschenMindest_monoton_ects`, `rechtzeitig_gdw_beide`, `aufhebungsfrist_nicht_frueher`

namespace AustrianLawLean.HG.Erloeschen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.HG.Fristen (Semesterart nachfristEnde bisStichtag bisStichtag_ja_gdw)
open AustrianLawLean.HG.Zulassung (Grund)

/-! ## Mindeststudienleistung (§ 63a) -/

/-- Mindestumfang der Studienleistung in den ersten vier Semestern: 16 ECTS-Anrechnungspunkte (§ 63a Abs 1
    Satz 1 HG). -/
def mindestEcts : Nat := 16

/-- Zahl der Semester, die in die ersten vier einzurechnen sind: `beurlaubt` je Semester (§ 63a Abs 3 HG:
    beurlaubte Semester zählen nicht). -/
def zaehlendeSemester (beurlaubt : List Bool) : Nat := (beurlaubt.filter fun b => !b).length

/-- Eine Studienleistung für die Mindeststudienleistung. Alle Felder sind Pflichtfelder. -/
structure Leistung where
  /-- ECTS-Anrechnungspunkte der Leistung. -/
  ects : Nat
  /-- Tag der Absolvierung (§ 63a Abs 2 Satz 2 HG: Der Zeitpunkt der Absolvierung ist maßgeblich). -/
  erbracht : Datum
  /-- Es handelt sich um eine Anerkennung nach § 56 HG (§ 63a Abs 1 Satz 2). -/
  anerkannt : Bool
  /-- Bei einer Anerkennung: Die zugrunde liegende Prüfung, Studienleistung, Tätigkeit oder Kompetenz wurde
      während der betreffenden Semester erbracht (ohne Bedeutung bei einer Leistung ohne Anerkennung). -/
  waehrendDerSemester : Bool
  deriving DecidableEq, Repr

/-- § 63a Abs 1 Satz 2 und Abs 2 HG: Die Leistung zählt, wenn sie spätestens am letzten Tag der Frist erbracht
    wurde und, falls sie anerkannt ist, während der betreffenden Semester erbracht wurde. `s` und `j` bestimmen
    das Ende der Frist (siehe Lesarten im Dateikopf). -/
def Leistung.zaehlt (s : Semesterart) (j : Nat) (l : Leistung) : Bool :=
  Datum.le l.erbracht (nachfristEnde s j) && (!l.anerkannt || l.waehrendDerSemester)

/-- Summe der anrechenbaren ECTS-Punkte. -/
def anrechenbareEcts (s : Semesterart) (j : Nat) (ls : List Leistung) : Nat :=
  ((ls.filter (Leistung.zaehlt s j)).map Leistung.ects).foldl (· + ·) 0

/-- § 59 Abs 1 Z 2a mit § 63a Abs 1, 3 und 5 HG: Erlischt die Zulassung wegen der Mindeststudienleistung? Vier
    zählende Semester sind vorbei, weniger als 16 ECTS sind erbracht und die Person hat keine Behinderung nach
    § 3 BGStG (Wertung). Setzt voraus, dass die Person ab dem Wintersemester 2022/23 zugelassen wurde (§ 80 Abs 20
    Z 6, geprüft in `erloeschenStichtag`). -/
def erloeschenMindest (semester ects : Nat) (behinderung : Wertung) : Wertung :=
  und (ofBool (decide (4 ≤ semester ∧ ects < mindestEcts))) (nicht behinderung)

/-- **Satz (Allaussage, Vergleich mit dem UG):** Für jede Zahl von Semestern und ECTS-Punkten und jede entschiedene
    Angabe zur Behinderung erlischt die Zulassung nach § 59 Abs 1 Z 2a HG genau dann, wenn sie nach § 68 Abs 1
    Z 2a UG erlischt (`UG.Studium.erlischt`). -/
theorem erloeschenMindest_wie_ug (n e : Nat) (b : Bool) :
    erloeschenMindest n e (ofBool b) = ofBool (UG.Studium.erlischt n e b) := by
  have hu : UG.Studium.mindestEcts = 16 := rfl
  have hm : mindestEcts = 16 := rfl
  by_cases h4 : 4 ≤ n <;> by_cases he : e < 16 <;> cases b <;>
    simp [erloeschenMindest, UG.Studium.erlischt, hu, hm, h4, he, ofBool, und, nicht]

/-- **Satz (feststehend schlägt offen):** Sind vier zählende Semester noch nicht vorbei oder sind mindestens 16
    ECTS erbracht, ist das Erlöschen „nein“, auch wenn die Behinderungsfrage offen ist. -/
theorem erloeschenMindest_nein_ohne_pflicht (n e : Nat) (b : Wertung) (h : n < 4 ∨ mindestEcts ≤ e) :
    erloeschenMindest n e b = .nein := by
  have : decide (4 ≤ n ∧ e < mindestEcts) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [erloeschenMindest, this, ofBool, und]

/-- **Satz:** Bei verneinter Behinderung gilt das Erlöschen, sobald vier Semester vorbei sind und weniger als 16
    ECTS erbracht wurden. -/
theorem erloeschenMindest_ja (n e : Nat) (hn : 4 ≤ n) (he : e < mindestEcts) :
    erloeschenMindest n e .nein = .ja := by
  have : decide (4 ≤ n ∧ e < mindestEcts) = true := by simp [hn, he]
  simp [erloeschenMindest, this, ofBool, und, nicht]

/-- **Satz (Monotonie):** Mehr ECTS machen das Erlöschen nie wahrscheinlicher: Erlischt die Zulassung bei `e'`
    ECTS, dann erst recht bei weniger. -/
theorem erloeschenMindest_monoton_ects (n e e' : Nat) (b : Wertung) (h : e ≤ e')
    (h' : erloeschenMindest n e' b = .ja) : erloeschenMindest n e b = .ja := by
  have h1 : decide (4 ≤ n ∧ e' < mindestEcts) = true := by
    cases hd : decide (4 ≤ n ∧ e' < mindestEcts) <;> simp_all [erloeschenMindest, ofBool, und]
  have h2 : decide (4 ≤ n ∧ e < mindestEcts) = true := by
    simp only [decide_eq_true_eq] at h1 ⊢
    omega
  have h3 : nicht b = .ja := by
    simp [erloeschenMindest, h1, ofBool, und] at h'
    cases b <;> simp_all [nicht]
  simp [erloeschenMindest, h2, h3, ofBool, und]

/-- **Satz (ausgewiesen):** Ein angehängtes beurlaubtes Semester zählt nicht (§ 63a Abs 3 HG). -/
theorem beurlaubung_zaehlt_nicht (l : List Bool) :
    zaehlendeSemester (l ++ [true]) = zaehlendeSemester l := by
  simp [zaehlendeSemester]

/-- **Satz (ausgewiesen):** Eine Anerkennung, deren zugrunde liegende Leistung nicht in den Semestern erbracht wurde, zählt
    nicht (§ 63a Abs 1 Satz 2 HG), wann immer sie erfolgt. -/
theorem ph_anerkennung_ausserhalb_zaehlt_nicht (s : Semesterart) (j n : Nat) (d : Datum) :
    ({ ects := n, erbracht := d, anerkannt := true, waehrendDerSemester := false } : Leistung).zaehlt s j
      = false := by
  simp [Leistung.zaehlt]

/-- Summe der ECTS, wenn die Frist des § 63a Abs 2 nach § 33 Abs 2 AVG auf den nächsten Werktag rückte. -/
def anrechenbareEctsVerschoben (s : Semesterart) (j : Nat) (ls : List Leistung) : Nat :=
  ((ls.filter fun l => Datum.le l.erbracht (Fristende.fristendeAvg33 (nachfristEnde s j)) &&
      (!l.anerkannt || l.waehrendDerSemester)).map Leistung.ects).foldl (· + ·) 0

/-- Laufende Nummer eines Semesters: Sommersemester `j` ist `2 j`, Wintersemester `j` (ab Oktober `j`) ist `2 j + 1`. -/
def semesterNummer : Semesterart → Nat → Nat
  | .winter, j => 2 * j + 1
  | .sommer, j => 2 * j

/-- Das Semester zu einer laufenden Nummer. -/
def semesterVon (n : Nat) : Semesterart × Nat := (if n % 2 = 1 then .winter else .sommer, n / 2)

/-- Position (ab 0) des `n`-ten zählenden (nicht beurlaubten) Semesters in der Liste. -/
def zaehlendePosition : Nat → List Bool → Option Nat
  | 0, _ => none
  | _, [] => none
  | n + 1, b :: rest =>
      if b then (zaehlendePosition (n + 1) rest).map (· + 1)
      else if n = 0 then some 0 else (zaehlendePosition n rest).map (· + 1)

/-- § 63a Abs 1 bis 3: Das Semester, in dessen Nachfrist die ECTS für die ersten vier zählenden Semester noch erbracht
    werden können: das auf das vierte zählende Semester folgende. `beurlaubt` nennt die Semester ab der Zulassung in ihrer
    Reihenfolge; `none`, solange keine vier zählenden vorbei sind. -/
def nachfristSemester (zulArt : Semesterart) (zulJahr : Nat) (beurlaubt : List Bool) : Option (Semesterart × Nat) :=
  (zaehlendePosition 4 beurlaubt).map fun i => semesterVon (semesterNummer zulArt zulJahr + i + 1)

/-- § 80 Abs 20 Z 6: Zulassung ab dem Wintersemester 2022/23? -/
def zulassungAbWs2022 (zulArt : Semesterart) (zulJahr : Nat) : Bool :=
  decide (semesterNummer .winter 2022 ≤ semesterNummer zulArt zulJahr)

/-- § 59 Abs 1 Z 2a, § 63a Abs 1, 2, 3 und 5 HG aus dem Zulassungssemester, den Beurlaubungen je abgelaufenem Semester und
    den einzelnen Leistungen: Stichtag (`nachfristSemester`) und Zahl der Semester folgen aus denselben Eingaben. Ergibt die
    Rechnung mit und ohne Verschiebung des Stichtags dasselbe, steht das Ergebnis fest, sonst ist es `offen`. § 63a gilt nur
    für die ab dem Wintersemester 2022/23 zu einem Bachelorstudium Zugelassenen (§ 80 Abs 20 Z 6); für früher Zugelassene
    ist das Ergebnis `nein`, ebenso solange keine vier zählenden Semester vorbei sind. -/
def erloeschenStichtag (zulArt : Semesterart) (zulJahr : Nat) (beurlaubt : List Bool) (ls : List Leistung)
    (behinderung : Wertung) : Wertung :=
  if !zulassungAbWs2022 zulArt zulJahr then .nein
  else match nachfristSemester zulArt zulJahr beurlaubt with
    | none => .nein
    | some (s, j) =>
      if erloeschenMindest 4 (anrechenbareEcts s j ls) behinderung
          = erloeschenMindest 4 (anrechenbareEctsVerschoben s j ls) behinderung then
        erloeschenMindest 4 (anrechenbareEcts s j ls) behinderung
      else .offen

/-- Grenzfälle: Ab dem Wintersemester 2022/23, nicht schon im Sommersemester 2022 (§ 80 Abs 20 Z 6). Die Nachfrist des
    Wintersemesters 2026/27 endet an einem Samstag; in der verschobenen Lesart zählt noch die Leistung vom 2. November, eine
    Anerkennung von außerhalb der Semester nicht. -/
theorem grenze_zulassung_und_verschiebung :
    zulassungAbWs2022 .winter 2022 = true ∧ zulassungAbWs2022 .sommer 2022 = false ∧
    anrechenbareEctsVerschoben .winter 2026
      [⟨5, ⟨2026, 11, 2⟩, false, false⟩, ⟨7, ⟨2026, 10, 1⟩, true, false⟩] = 5 ∧
    erloeschenStichtag .winter 2024 [false, false, false] [] .nein = .nein := by decide +kernel

/-- **Satz (§ 80 Abs 20 Z 6):** Wer vor dem Wintersemester 2022/23 zugelassen wurde, verliert die Zulassung nicht wegen der
    Mindeststudienleistung. -/
theorem vor_ws2022_kein_erloeschen (a : Semesterart) (j : Nat) (l : List Bool) (ls : List Leistung) (b : Wertung)
    (h : zulassungAbWs2022 a j = false) : erloeschenStichtag a j l ls b = .nein := by
  simp [erloeschenStichtag, h]

/-- Beispiele zum Ableiten des Stichtags: Zulassung im Wintersemester 2024/25, vier Semester ohne Beurlaubung: Nachfrist im
    Wintersemester 2026/27 (31. Oktober 2026). Mit einem beurlaubten zweiten Semester verschiebt sie sich in das
    Sommersemester 2027; bei drei abgelaufenen Semestern gibt es noch keine. -/
theorem beispiel_nachfristSemester :
    nachfristSemester .winter 2024 [false, false, false, false] = some (.winter, 2026) ∧
    nachfristSemester .winter 2024 [false, true, false, false, false] = some (.sommer, 2027) ∧
    nachfristSemester .sommer 2025 [false, false, false, false] = some (.sommer, 2027) ∧
    nachfristSemester .winter 2024 [false, false, false] = none ∧
    nachfristSemester .winter 2024 [false, false, false, false, false] = some (.winter, 2026) := by decide

/-- **Satz (Monotonie):** Steht bei `e` ECTS fest, dass die Zulassung nicht erlischt, dann erst recht bei mehr ECTS. -/
theorem erloeschenMindest_monoton_nein (n e e' : Nat) (b : Wertung) (h : e ≤ e')
    (h' : erloeschenMindest n e b = .nein) : erloeschenMindest n e' b = .nein := by
  by_cases hd : 4 ≤ n ∧ e' < mindestEcts
  · have he : decide (4 ≤ n ∧ e < mindestEcts) = true := by
      simp only [decide_eq_true_eq]; omega
    have hd' : decide (4 ≤ n ∧ e' < mindestEcts) = true := by simp [hd]
    simpa [erloeschenMindest, he, hd'] using h'
  · have hd' : decide (4 ≤ n ∧ e' < mindestEcts) = false := by
      simp only [decide_eq_false_iff_not]; exact hd
    simp [erloeschenMindest, hd', ofBool, und]

/-- Beispiele zum Stichtag am Samstag, 31. Oktober 2026 (Zulassung im Wintersemester 2024/25): 6 ECTS vom Sonntag,
    1. November, lassen das Erlöschen offen; 6 ECTS vom 3. November nicht; eine während der Semester erbrachte, anerkannte
    Leistung zählt. Ein Semester mehr im Studium verschiebt den Stichtag nicht; später erbrachte ECTS zählen nicht. -/
theorem beispiel_stichtag :
    erloeschenStichtag .winter 2024 [false, false, false, false]
      [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 11, 1⟩, false, true⟩] .nein = .offen ∧
    erloeschenStichtag .winter 2024 [false, false, false, false]
      [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 11, 3⟩, false, true⟩] .nein = .ja ∧
    erloeschenStichtag .winter 2024 [false, false, false, false]
      [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 6, 1⟩, true, true⟩] .nein = .nein ∧
    erloeschenStichtag .winter 2024 [false, false, false, false, false]
      [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2027, 1, 15⟩, false, true⟩] .nein = .ja ∧
    anrechenbareEcts .winter 2026 [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 6, 1⟩, true, true⟩] = 16 := by
  decide +kernel

/-- Beispiele (Wintersemester als Nachfrist im Jahr 2026, Frist 31. Oktober): 10 ECTS Prüfungen und 8 ECTS
    einer vor dem Studium erbrachten, dann anerkannten Leistung ergeben 10 anrechenbare ECTS, die Zulassung
    erlischt nach vier Semestern (bei verneinter Behinderung); eine am 31. Oktober erbrachte Prüfung zählt, eine
    vom 1. November nicht; mit 10 und 6 ECTS vom 31. Oktober ist die Grenze von 16 erreicht;
    bei offener Behinderungsfrage ist das Ergebnis `offen`; bei einer Behinderung `nein`. -/
theorem beispiel_mindeststudienleistung :
    anrechenbareEcts .winter 2026
      [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨8, ⟨2025, 3, 1⟩, true, false⟩] = 10 ∧
    anrechenbareEcts .winter 2026 [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 10, 31⟩, false, true⟩] = 16 ∧
    anrechenbareEcts .winter 2026 [⟨10, ⟨2026, 6, 1⟩, false, true⟩, ⟨6, ⟨2026, 11, 1⟩, false, true⟩] = 10 ∧
    erloeschenMindest 4 10 .nein = .ja ∧ erloeschenMindest 4 16 .nein = .nein ∧
    erloeschenMindest 3 0 .nein = .nein ∧ erloeschenMindest 4 10 .offen = .offen ∧
    erloeschenMindest 4 10 .ja = .nein ∧ erloeschenMindest 4 16 .offen = .nein := by
  decide

/-! ## Die Gründe des Erlöschens (§ 59 Abs 1 und 3) -/

/-- Stand eines Antrags nach § 43a Abs 4 (§ 59 Abs 1 Z 7: „ein allfälliger Antrag … zurück- oder abgewiesen“). -/
inductive Antrag43a where
  | keiner
  | abgewiesen
  /-- Gestellt, noch nicht entschieden. -/
  | anhaengig
  | stattgegeben
  deriving DecidableEq, Repr

/-- Die Tatsachen, aus denen sich das Erlöschen der Zulassung ergibt (§ 59 Abs 1 HG). Alle Felder sind
    Pflichtfelder. -/
structure Sachverhalt where
  /-- Z 1: Die oder der Studierende hat sich vom Studium abgemeldet. -/
  abgemeldet : Bool
  /-- Z 2: Die Meldung der Fortsetzung des Studiums wurde unterlassen. -/
  meldungUnterlassen : Bool
  /-- Z 2a: Die Mindeststudienleistung wurde nicht erbracht (Ergebnis von `erloeschenStichtag`, kann `offen` sein). -/
  mindeststudienleistungFehlt : Wertung
  /-- Z 3: Bei der letzten zulässigen Wiederholung einer vorgeschriebenen Prüfung negativ beurteilt. -/
  letzteWiederholungNegativ : Bool
  /-- Z 3: Diese Prüfung wurde nach § 44 Abs 1 aufgehoben. -/
  pruefungAufgehoben : Bool
  /-- Z 5: Das Teilstudium im Befristungsausmaß wurde absolviert (befristete Zulassung). -/
  befristungAbsolviert : Bool
  /-- Z 6: Das Studium wurde durch positive Beurteilung der letzten vorgeschriebenen Prüfung abgeschlossen. -/
  abgeschlossen : Bool
  /-- Z 7: Praktikum im Lehramtsstudium bei der letzten zulässigen Wiederholung negativ beurteilt (auch ein
      Verweis von der Praxisschule). -/
  praktikumNegativ : Bool
  /-- Z 7: Stand des allfälligen Antrags nach § 43a Abs 4. -/
  antrag43a : Antrag43a
  /-- Z 8: Durch Bescheid des Rektorats vom Studium ausgeschlossen. -/
  ausgeschlossen : Bool
  /-- Z 9: Aus dem Dienstverhältnis als Lehrerin oder Lehrer im Bachelorstudium für die Sekundarstufe
      (Berufsbildung) ausgeschieden. -/
  ausgeschieden : Bool
  /-- Z 9: Das Dienstverhältnis war auf bestimmte Zeit eingegangen und endete durch Zeitablauf. -/
  befristetDurchZeitablauf : Bool
  deriving DecidableEq, Repr

/-- § 59 Abs 1 HG: Die feststehenden Gründe, aus denen die Zulassung erlischt (Z 4 ist aufgehoben). -/
def gruende (s : Sachverhalt) : List Grund :=
  (if s.abgemeldet then [Grund.abmeldung] else []) ++
  (if s.meldungUnterlassen then [Grund.meldungUnterlassen] else []) ++
  (if s.mindeststudienleistungFehlt = .ja then [Grund.mindeststudienleistung] else []) ++
  (if s.letzteWiederholungNegativ && !s.pruefungAufgehoben then [Grund.letzteWiederholung] else []) ++
  (if s.befristungAbsolviert then [Grund.befristungAbsolviert] else []) ++
  (if s.abgeschlossen then [Grund.abschluss] else []) ++
  (if s.praktikumNegativ && (s.antrag43a == .keiner || s.antrag43a == .abgewiesen) then [Grund.praktikumNegativ] else []) ++
  (if s.ausgeschlossen then [Grund.ausschluss] else []) ++
  (if s.ausgeschieden && !s.befristetDurchZeitablauf then [Grund.ausscheidenDienstverhaeltnis] else [])

/-- § 59 Abs 1 HG: Die Zulassung erlischt, wenn mindestens ein Grund feststeht (`ja`); hängt es nur an der offenen
    Mindeststudienleistung oder an einem anhängigen Antrag nach § 43a Abs 4, ist es `offen`. -/
def erlischt (s : Sachverhalt) : Wertung :=
  if !(gruende s).isEmpty then .ja
  else if s.mindeststudienleistungFehlt = .offen ∨ (s.praktikumNegativ = true ∧ s.antrag43a = .anhaengig) then .offen
  else .nein

/-- § 59 Abs 3 Satz 1 HG: In den Fällen der Z 3, 7 und 9 (Z 4 ist aufgehoben; Abs 2 ist nicht modelliert) ist
    das Erlöschen schriftlich mitzuteilen (`some true`); zu den anderen Fällen schweigt der Satz (`none`). -/
def mitteilungspflichtig : Grund → Option Bool
  | .letzteWiederholung | .praktikumNegativ | .ausscheidenDienstverhaeltnis => some true
  | _ => none

/-- **Satz (ausgewiesen; § 59 Abs 1 Z 3 mit § 44 Abs 1 Satz 4):** Wurde die Prüfung aufgehoben, tritt Z 3 nicht ein. -/
theorem z3_aufgehoben_kein_erloeschen (s : Sachverhalt) (h : s.pruefungAufgehoben = true) :
    Grund.letzteWiederholung ∉ gruende s := by
  simp [gruende, h]

/-- **Satz (ausgewiesen):** Wurde dem Antrag nach § 43a Abs 4 stattgegeben, tritt Z 7 nicht ein. -/
theorem z7_stattgegeben_kein_erloeschen (s : Sachverhalt) (h : s.antrag43a = .stattgegeben) :
    Grund.praktikumNegativ ∉ gruende s := by
  simp [gruende, h]

/-- **Satz (ausgewiesen):** Ein Dienstverhältnis, das durch Zeitablauf endet, lässt Z 9 nicht eintreten. -/
theorem z9_zeitablauf_kein_erloeschen (s : Sachverhalt) (h : s.befristetDurchZeitablauf = true) :
    Grund.ausscheidenDienstverhaeltnis ∉ gruende s := by
  simp [gruende, h]

/-- **Satz (ausgewiesen; Allaussage):** Zu Z 1, 2, 2a, 5, 6 und 8 ordnet § 59 Abs 3 Satz 1 keine Mitteilung an; das
    Modell sagt dort „nicht geregelt“. -/
theorem mitteilung_nicht_angeordnet (g : Grund)
    (h : g = .abmeldung ∨ g = .meldungUnterlassen ∨ g = .mindeststudienleistung ∨
      g = .befristungAbsolviert ∨ g = .abschluss ∨ g = .ausschluss) : mitteilungspflichtig g = none := by
  rcases h with h | h | h | h | h | h <;> subst h <;> rfl

/-- Beispiele: Wer nur die Mindeststudienleistung nicht erbracht hat, verliert die Zulassung; wer bei der letzten
    Wiederholung negativ beurteilt wurde, verliert sie (mit Mitteilung), es sei denn, die Prüfung wurde aufgehoben;
    ein anhängiger Antrag nach § 43a Abs 4 oder eine offene Mindeststudienleistung lassen es offen. -/
theorem beispiel_gruende :
    gruende ⟨false, false, .ja, false, false, false, false, false, .keiner, false, false, false⟩ =
      [Grund.mindeststudienleistung] ∧
    gruende ⟨false, false, .nein, true, false, false, false, false, .keiner, false, false, false⟩ =
      [Grund.letzteWiederholung] ∧
    erlischt ⟨false, false, .nein, true, true, false, false, false, .keiner, false, false, false⟩ = .nein ∧
    erlischt ⟨false, false, .nein, false, false, false, false, true, .anhaengig, false, false, false⟩ = .offen ∧
    erlischt ⟨false, false, .nein, false, false, false, false, true, .abgewiesen, false, false, false⟩ = .ja ∧
    erlischt ⟨false, false, .offen, false, false, false, false, false, .keiner, false, false, false⟩ = .offen ∧
    erlischt ⟨true, false, .offen, false, false, false, false, false, .keiner, false, false, false⟩ = .ja ∧
    mitteilungspflichtig .letzteWiederholung = some true ∧ mitteilungspflichtig .mindeststudienleistung = none := by
  decide

/-- Z 7: Ohne Antrag nach § 43a Abs 4 ist das negativ beurteilte Praktikum ein Grund. -/
theorem praktikum_ohne_antrag :
    erlischt ⟨false, false, .nein, false, false, false, false, true, .keiner, false, false, false⟩ = .ja := by decide

/-- § 59 Abs 1 Z 9 Halbsatz 2 HG: Zeitpunkt des Erlöschens bei Z 9: das Ende des Semesters des Ausscheidens, bei
    vorzeitiger Auflösung nach § 34 Abs 3 VBG 1948 der Zeitpunkt der Auflösung. -/
def erloeschenZ9 (ausscheiden semesterEnde : Datum) (vorzeitigeAufloesungVBG : Bool) : Datum :=
  if vorzeitigeAufloesungVBG then ausscheiden else semesterEnde

/-- Beispiele: Scheidet die Lehrerin am 15. Dezember 2026 aus (das Semester endet am 28. Februar 2027), erlischt
    die Zulassung am 28. Februar 2027; bei vorzeitiger Auflösung am 15. Dezember 2026. -/
theorem beispiel_z9 :
    erloeschenZ9 ⟨2026, 12, 15⟩ ⟨2027, 2, 28⟩ false = ⟨2027, 2, 28⟩ ∧
    erloeschenZ9 ⟨2026, 12, 15⟩ ⟨2027, 2, 28⟩ true = ⟨2026, 12, 15⟩ := by
  decide

/-! ## Meldung der Fortsetzung des Studiums (§ 55) -/

/-- Hilfssatz: Zwei Kalendertage sind stets vergleichbar. -/
theorem le_total_datum (a b : Datum) : Datum.le a b = true ∨ Datum.le b a = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Hilfssatz: Die kalendarische Ordnung ist transitiv. -/
theorem le_trans_datum {a b c : Datum} (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- § 55 Abs 2 HG (Lesart): Die Meldung der Fortsetzung wird an dem Tag wirksam, an dem sowohl die Meldung als
    auch die Beiträge eingelangt sind, also am späteren der beiden Tage. -/
def wirksamAb (meldung beitraege : Datum) : Datum :=
  if Datum.le meldung beitraege then beitraege else meldung

/-- § 55 Abs 1 und 2 HG (Lesart): Ist die Meldung der Fortsetzung bis zum Ende der Frist wirksam geworden
    (31. Oktober im Wintersemester, 31. März im Sommersemester)? Zwischen einem Stichtag an einem freien Tag und dem
    nächsten Werktag `offen` (`bisStichtag`). -/
def fortsetzungRechtzeitig (s : Semesterart) (j : Nat) (meldung beitraege : Datum) : Wertung :=
  bisStichtag (nachfristEnde s j) (wirksamAb meldung beitraege)

/-- **Satz (Allaussage):** Die Meldung steht genau dann als rechtzeitig fest, wenn sowohl die Meldung als auch die
    Beiträge bis zum Stichtag eingelangt sind. -/
theorem rechtzeitig_gdw_beide (s : Semesterart) (j : Nat) (m b : Datum) :
    fortsetzungRechtzeitig s j m b = .ja ↔
      (Datum.le m (nachfristEnde s j) = true ∧ Datum.le b (nachfristEnde s j) = true) := by
  unfold fortsetzungRechtzeitig wirksamAb
  rw [bisStichtag_ja_gdw]
  by_cases h : Datum.le m b = true
  · simp only [h, ite_true]
    exact ⟨fun h2 => ⟨le_trans_datum h h2, h2⟩, fun h2 => h2.2⟩
  · have hb : Datum.le b m = true := (le_total_datum m b).resolve_left h
    simp only [h]
    exact ⟨fun h2 => ⟨h2, le_trans_datum hb h2⟩, fun h2 => h2.1⟩

/-- Beispiele (Wintersemester 2026/27, Stichtag Samstag, 31. Oktober 2026): Meldung am 20. und Beiträge am 31. Oktober sind
    rechtzeitig; Beiträge am Sonntag, 1. November, lassen es offen; am 4. November ist es zu spät. -/
theorem beispiel_fortsetzung :
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 20⟩ ⟨2026, 10, 31⟩ = .ja ∧
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 20⟩ ⟨2026, 11, 1⟩ = .offen ∧
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 11, 4⟩ ⟨2026, 10, 20⟩ = .nein := by
  decide +kernel

/-- Unterschied zur Gegenlesart der Rückwirkung: Die Meldung selbst liegt vor dem Stichtag, die Beiträge gehen am
    4. November ein. Nach der Lesart des Modells zu spät; wirkte die Meldung zurück, wäre ihr Tag (20. Oktober) rechtzeitig. -/
theorem lesart_rueckwirkung_unterschied :
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 20⟩ ⟨2026, 11, 4⟩ = .nein ∧
    bisStichtag (nachfristEnde .winter 2026) ⟨2026, 10, 20⟩ = .ja := by
  decide +kernel

/-! ## Antrag auf Aufhebung einer negativ beurteilten Prüfung (§ 44 Abs 1) -/

open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen kalender2026 tagNr)

/-- § 44 Abs 1 Satz 3 HG (Anwendung der Fristregeln des AVG): Ende der Frist von vier Wochen ab der
    Bekanntgabe der Beurteilung, verschoben nach § 33 Abs 2 AVG, wenn der Endtag frei ist. -/
def aufhebungsfristEnde (k : Kalender) (bekanntgabe : Tag) : Tag :=
  fristEndeWochen k bekanntgabe 4

/-- **Satz (Allaussage):** Die Frist endet nie vor dem Tag, der vier Wochen (28 Tage) nach der Bekanntgabe
    liegt. -/
theorem aufhebungsfrist_nicht_frueher (k : Kalender) (b : Tag) :
    b + 28 ≤ aufhebungsfristEnde k b := by
  unfold aufhebungsfristEnde fristEndeWochen
  exact AVG.Fristen.verschiebe_nie_frueher k _ _

/-- Beispiele: Wird die Beurteilung am Mittwoch, 2. Dezember 2026 bekanntgegeben, endet die Frist am Mittwoch,
    30. Dezember 2026; wird sie am Freitag, 4. Dezember 2026 bekanntgegeben, wäre der Endtag der Feiertag
    1. Jänner 2027, die Frist endet deshalb am Montag, 4. Jänner 2027 (Samstag und Sonntag sind frei). -/
theorem beispiel_aufhebungsfrist :
    aufhebungsfristEnde kalender2026 (tagNr 2026 12 2) = tagNr 2026 12 30 ∧
    aufhebungsfristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 := by
  decide

end AustrianLawLean.HG.Erloeschen
