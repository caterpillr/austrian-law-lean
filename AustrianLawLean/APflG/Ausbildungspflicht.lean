import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Ausbildungspflicht bis 18 (APflG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Ausbildungspflichtgesetz
(Gesetzesnummer 20009604): § 1 (`NOR40185550`), § 3 (`NOR40262640`), § 4 (`NOR40259129`), § 5
(`NOR40210608`).

Zitate:
* **§ 1 Abs 1 APflG:** „Dieses Bundesgesetz regelt die Verpflichtung zu einer Bildung oder Ausbildung
  für Jugendliche, welche die allgemeine Schulpflicht erfüllt haben (Ausbildungspflicht).“
* **§ 3 Abs 1 APflG:** „Die Ausbildungspflicht betrifft Jugendliche bis zur Vollendung des 18.
  Lebensjahres, die die allgemeine Schulpflicht erfüllt haben und sich nicht nur vorübergehend in
  Österreich aufhalten.“
* **§ 4 Abs 1 APflG:** „Die Erziehungsberechtigten sind verpflichtet, dafür zu sorgen, dass Jugendliche,
  die die allgemeine Schulpflicht erfüllt haben, bis zur Vollendung des 18. Lebensjahres einer
  Bildungs- oder Ausbildungsmaßnahme oder einer auf diese vorbereitenden Maßnahme nachgehen. Die
  Ausbildungspflicht endet vor Vollendung des 18. Lebensjahres, wenn nach Erfüllung der allgemeinen Schulpflicht eine
  mindestens zweijährige (berufsbildende) mittlere Schule, eine Lehrausbildung nach dem BAG oder nach dem
  LFBAG, eine gesundheitsberufliche Ausbildung von mindestens 2500 Stunden nach gesundheitsrechtlichen
  Vorschriften oder eine Teilqualifizierung gemäß § 8b Abs. 2 (auch in Verbindung mit § 8c) BAG oder
  gemäß § 11b LFBAG erfolgreich abgeschlossen wurde.“
* **§ 4 Abs 2 APflG:** „Die Ausbildungspflicht kann insbesondere erfüllt werden durch 1. einen gültigen
  Lehr- oder Ausbildungsvertrag nach dem BAG oder nach dem LFBAG, 2. eine Ausbildung nach
  gesundheitsrechtlichen Vorschriften, 3. den Besuch weiterführender Schulen wie den Besuch einer
  allgemein bildenden höheren oder berufsbildenden mittleren oder höheren Schule, 4. den Besuch von auf
  schulische Externistenprüfungen oder auf einzelne Ausbildungen vorbereitenden Kursen, zB Lehrgänge zur
  Vorbereitung auf die Pflichtschulabschlussprüfung, oder Berufsausbildungsmaßnahmen, 5. die Teilnahme
  an arbeitsmarktpolitischen Maßnahmen, 6. die Teilnahme an einer Maßnahme für Jugendliche mit
  Assistenzbedarf […], 7. eine nach Abs. 3 zulässige Beschäftigung.“
* **§ 4 Abs 3 Satz 1 APflG:** „Die Erfüllung der Ausbildungspflicht gemäß Abs. 2 Z 5 bis 7 setzt voraus,
  dass eine derartige Maßnahme oder Beschäftigung mit einem Perspektiven- oder Betreuungsplan, der
  gemäß § 14 Abs. 2 vom Arbeitsmarktservice (AMS) oder vom Sozialministeriumservice (SMS) oder in deren
  Auftrag erstellt wurde, vereinbar ist.“
* **§ 4 Abs 4 APflG:** „Ausbildungsfreie Zeiträume von bis zu drei Monaten innerhalb von zwölf
  Kalendermonaten stellen keine Verletzung der Ausbildungspflicht dar. Dasselbe gilt für Zeiträume
  (Wartezeiten), in denen trotz Bereitschaft der Jugendlichen oder Teilnahme am Verfahren gemäß § 14
  keine Ausbildungsmaßnahmen bereitgestellt werden können.“
* **§ 5 Abs 1 APflG:** „Außerhalb ausbildungsfreier Zeiträume nach § 4 Abs. 4 erfüllen Jugendliche, die
  keine Schule besuchen, die Ausbildungspflicht mit einem Arbeitsverhältnis nur dann, wenn die im Rahmen
  dieses Arbeitsverhältnisses ausgeübte Beschäftigung von einem aktuellen Perspektiven- oder
  Betreuungsplan umfasst ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Auf die Schulpflicht folgt die Ausbildungspflicht, nie beide zugleich (`nie_beide`) und ohne
  Lücke (`keine_luecke`):** Wer die neun Schuljahre hinter sich hat und noch nicht 18 ist, ist
  ausbildungspflichtig, sofern kein Abschluss nach § 4 Abs 1 Satz 2 vorliegt. Das Zeitfenster ist nie
  leer: Die Schulpflicht endet immer vor dem 18. Geburtstag (`schulpflicht_endet_vor_18`).
* **Abschluss beendet die Pflicht vorzeitig (`abschluss_beendet`).**
* **Maßnahmen nach § 4 Abs 2 Z 5 bis 7 erfüllen nur mit Plan (`erfuellt_beispiele`),** ebenso
  Beschäftigung nach § 5 Abs 1. Ausbildungsfreie Zeit bis zu drei Monaten in zwölf Kalendermonaten und
  Wartezeiten sind keine Verletzung (`verletzung_beispiele`).

**Annahmen:** „bis zur Vollendung des 18. Lebensjahres“ heißt bis zum Beginn des 18. Geburtstags
(§ 903 Satz 1 ABGB, siehe `Grundlagen/Lebensalter.lean`). Die Ausbildungsmaßnahme ist als eine Zahl
ausbildungsfreier Monate in den letzten zwölf Kalendermonaten abgebildet (ohne tagesgenaue Zählung).

## Nicht modelliert

* Das Verfahren (AMS, SMS, Koordinierungsstellen, Beratung), die Strafbestimmungen und die
  Meldepflichten (§§ 6 ff, 13 ff), die Reichweite des Begriffs „nicht nur vorübergehend“ und die
  Asyl-Verordnung nach § 3 Abs 2 (Parameter `aufenthalt`).
* Die genaue Zählung von „zwölf Kalendermonaten“ und Fristen; welche Ausbildung als „weiterführende
  Schule“ gilt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.APflG.Ausbildungspflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.SchPflG

/-- Sachverhalt zur Ausbildungspflicht außerhalb des Alters. -/
structure Lage where
  /-- § 3 Abs 1 und 2: Der Jugendliche hält sich nicht nur vorübergehend in Österreich auf (oder fällt
      unter die Verordnung nach § 62 Abs 1 AsylG 2005). -/
  aufenthalt : Bool := true
  /-- § 4 Abs 1 Satz 2: Nach Erfüllung der Schulpflicht wurde eine mindestens zweijährige mittlere
      Schule, eine Lehre, eine gesundheitsberufliche Ausbildung von mindestens 2500 Stunden oder eine
      Teilqualifizierung erfolgreich abgeschlossen. -/
  abschluss : Bool := false
  deriving DecidableEq, Repr

/-- Die Schulpflicht ist erfüllt: Die neun Schuljahre (`SchPflG.Schulpflicht.ende`) sind vorbei. -/
def schulpflichtErfuellt (geb stichtag : Datum) : Bool :=
  Datum.le (Schulpflicht.ende geb) stichtag

/-- § 3 Abs 1 mit § 4 Abs 1: Ist der Jugendliche am `stichtag` ausbildungspflichtig? Schulpflicht
    erfüllt, 18. Lebensjahr noch nicht vollendet, Aufenthalt nicht nur vorübergehend, kein
    Abschluss nach § 4 Abs 1 Satz 2. -/
def ausbildungspflichtig (geb stichtag : Datum) (l : Lage) : Bool :=
  schulpflichtErfuellt geb stichtag && !Datum.vollendetAmAnfang geb stichtag 18 &&
    l.aufenthalt && !l.abschluss

/-- Befund: Schulpflicht und Ausbildungspflicht schließen einander aus. -/
theorem nie_beide (geb stichtag : Datum) (l : Lage) :
    ¬ (Schulpflicht.schulpflichtig geb stichtag = true ∧
       ausbildungspflichtig geb stichtag l = true) := by
  intro ⟨h1, h2⟩
  simp only [Schulpflicht.schulpflichtig, Bool.and_eq_true, ausbildungspflichtig,
    schulpflichtErfuellt] at h1 h2
  unfold Datum.lt at h1
  unfold Datum.le at h2
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
  omega

/-- Befund: Wer nach Beginn der Schulpflicht noch nicht 18 ist, Aufenthalt hat und keinen Abschluss,
    ist schulpflichtig oder ausbildungspflichtig: Es gibt keine Lücke zwischen den Pflichten. -/
theorem keine_luecke (geb stichtag : Datum) (l : Lage)
    (hs : Datum.le (Schulpflicht.beginn geb) stichtag = true)
    (h18 : Datum.vollendetAmAnfang geb stichtag 18 = false)
    (ha : l.aufenthalt = true) (hab : l.abschluss = false) :
    Schulpflicht.schulpflichtig geb stichtag = true ∨
      ausbildungspflichtig geb stichtag l = true := by
  by_cases h : Datum.lt stichtag (Schulpflicht.ende geb) = true
  · left
    simp [Schulpflicht.schulpflichtig, hs, h]
  · right
    have h' : Datum.le (Schulpflicht.ende geb) stichtag = true := by
      unfold Datum.lt at h
      unfold Datum.le
      simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
      omega
    simp [ausbildungspflichtig, schulpflichtErfuellt, h', h18, ha, hab]

/-- Befund: Die Schulpflicht endet vor dem 18. Geburtstag, das Zeitfenster der Ausbildungspflicht ist
    also nie leer. -/
theorem schulpflicht_endet_vor_18 (geb : Datum) :
    Datum.lt (Schulpflicht.ende geb) (Datum.geburtstag geb 18) = true := by
  unfold Datum.lt Datum.geburtstag Schulpflicht.ende Schulpflicht.beginn
  by_cases hm : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
  · simp only [hm, ite_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  · simp only [hm, ite_false, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega

/-- Befund (§ 4 Abs 1 Satz 2): Ein erfolgreicher Abschluss beendet die Ausbildungspflicht. -/
theorem abschluss_beendet (geb stichtag : Datum) (l : Lage) (h : l.abschluss = true) :
    ausbildungspflichtig geb stichtag l = false := by
  simp [ausbildungspflichtig, h]

/-- Beispiele für beide Ausgänge: Eine Jugendliche, am 15. März 2011 geboren, ist am 1. Oktober 2026
    (Schulpflicht seit 1. September 2026 erfüllt) ausbildungspflichtig, am 14. März 2029 noch, ab dem
    15. März 2029 (18. Geburtstag) nicht mehr, also auch am 1. Oktober 2029 nicht; mit Lehrabschluss
    oder ohne Aufenthalt nie; am 31. August 2026 noch schulpflichtig. -/
theorem ausbildungspflichtig_beispiele :
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2026, 10, 1⟩ {} = true ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2026, 8, 31⟩ {} = false ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2029, 3, 14⟩ {} = true ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2029, 3, 15⟩ {} = false ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2029, 10, 1⟩ {} = false ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2027, 10, 1⟩ { abschluss := true } = false ∧
    ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2027, 10, 1⟩ { aufenthalt := false } = false := by
  decide

/-! ## Erfüllung der Ausbildungspflicht (§ 4 Abs 2 bis 4, § 5) -/

/-- Was der Jugendliche tut (§ 4 Abs 2). -/
inductive Taetigkeit where
  /-- Z 1: gültiger Lehr- oder Ausbildungsvertrag nach BAG oder LFBAG. -/
  | lehre
  /-- Z 2: Ausbildung nach gesundheitsrechtlichen Vorschriften. -/
  | gesundheitsAusbildung
  /-- Z 3: Besuch einer weiterführenden Schule. -/
  | weiterfuehrendeSchule
  /-- Z 4: Vorbereitungskurse oder Berufsausbildungsmaßnahmen. -/
  | kurs
  /-- Z 5: arbeitsmarktpolitische Maßnahme. -/
  | arbeitsmarktMassnahme
  /-- Z 6: Maßnahme für Jugendliche mit Assistenzbedarf. -/
  | assistenzMassnahme
  /-- Z 7 und § 5: eine Beschäftigung. -/
  | beschaeftigung
  /-- keine der Genannten. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und 3, § 5 Abs 1: Erfüllt die Tätigkeit die Ausbildungspflicht? Z 5 bis 7 und die
    Beschäftigung nur, wenn sie mit einem Perspektiven- oder Betreuungsplan vereinbar ist
    (`planVereinbar`). -/
def erfuellt (t : Taetigkeit) (planVereinbar : Bool) : Bool :=
  match t with
  | .lehre | .gesundheitsAusbildung | .weiterfuehrendeSchule | .kurs => true
  | .arbeitsmarktMassnahme | .assistenzMassnahme | .beschaeftigung => planVereinbar
  | .nichts => false

/-- § 4 Abs 4: Wird die Ausbildungspflicht verletzt? Nur wenn sie nicht erfüllt wird, die
    ausbildungsfreie Zeit in den letzten zwölf Kalendermonaten drei Monate übersteigt und keine
    Wartezeit vorliegt (keine Maßnahme bereitgestellt trotz Bereitschaft). -/
def verletzung (t : Taetigkeit) (planVereinbar : Bool) (freieMonate : Nat) (wartezeit : Bool) : Bool :=
  !erfuellt t planVereinbar && decide (3 < freieMonate) && !wartezeit

/-- Befund: Bis zu drei ausbildungsfreie Monate sind nie eine Verletzung. -/
theorem drei_monate_frei (t : Taetigkeit) (p : Bool) (m : Nat) (w : Bool) (h : m ≤ 3) :
    verletzung t p m w = false := by
  simp only [verletzung, Bool.and_eq_false_iff, Bool.not_eq_eq_eq_not,
    decide_eq_false_iff_not]
  left; right; omega

theorem erfuellt_beispiele :
    erfuellt .lehre false = true ∧ erfuellt .weiterfuehrendeSchule false = true ∧
    erfuellt .arbeitsmarktMassnahme false = false ∧ erfuellt .arbeitsmarktMassnahme true = true ∧
    erfuellt .beschaeftigung false = false ∧ erfuellt .beschaeftigung true = true ∧
    erfuellt .nichts true = false := by
  decide

theorem verletzung_beispiele :
    verletzung .nichts false 2 false = false ∧
    verletzung .nichts false 5 false = true ∧
    verletzung .nichts false 5 true = false ∧
    verletzung .lehre false 5 false = false ∧
    verletzung .beschaeftigung false 6 false = true := by
  decide

end AustrianLawLean.APflG.Ausbildungspflicht
