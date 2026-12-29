import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz: Kinderschutzkonzept und Sprachstandsfeststellung (§§ 3b, 14b)

Wortlaut aus dem RIS (Gesetzesnummer 20000229), CC BY 4.0. § 3b Dokumentnummer LKT40013106 (seit 30. Juli 2019), § 14b
Dokumentnummer LKT40021362 (seit 1. September 2026).

§ 3b Abs 1: „Die Förderung der Bildungssprache Deutsch mit Fokus auf die Sprachkompetenzen bei Schuleintritt hat jedenfalls ab
dem Alter von vier Jahren stattzufinden.“

§ 3b Abs 3: „Für jedes Kind ist in dem Jahr, in dem es das erste Mal eine Kinderbildungs- und -betreuungseinrichtung besucht,
jedoch frühestens mit drei Jahren, durch entsprechend qualifizierte Personen eine Sprachstandsfeststellung vorzunehmen. Wird
dabei ein Sprachförderbedarf festgestellt, ist eine Sprachförderung durch entsprechend qualifizierte Personen durchzuführen.
Die letzte Sprachstandsfeststellung hat vor Schuleintritt des Kindes am Ende des letzten Kindergartenjahres zu erfolgen.“

§ 3b Abs 4: „Besteht während des Kindergartenjahres die begründete Annahme, dass ein Kind keinen Sprachförderbedarf mehr
aufweist, kann dies durch eine außerordentliche Sprachstandsfeststellung festgestellt werden.“

§ 14b Abs 5: „Der Prozess der Entwicklung eines Kinderschutzkonzeptes ist so auszugestalten, dass pro Kindergartenjahr
zumindest ein Bereich nach Abs. 3 lit. a bis e in der vorgesehenen Reihenfolge bearbeitet wird und insgesamt die Dauer fünf
Jahre nicht übersteigt.“

§ 14b Abs 6: „In jeder Kinderbildungs- und -betreuungseinrichtung ist aus dem dort beschäftigten pädagogischen Personal eine
Ansprechperson für Kinderschutzthematiken zur allgemeinen fachlichen Begleitung des dortigen pädagogischen Personals zu
ernennen. Diese Ansprechperson hat a) in den ersten zwei Jahren ihrer Bestellung eine jährliche Fortbildung im Ausmaß von
mindestens zehn Stunden und b) ab dem dritten Jahr jährlich eine Fortbildung im Ausmaß von mindestens vier Stunden zum Thema
Kinderschutz und Kinderrechte zu absolvieren.“

## Befunde

* **Fünf Bereiche, fünf Jahre.** Wer in jedem Jahr nur das Mindestmaß bearbeitet, ist erst im fünften Jahr fertig; ein Jahr
  ohne Bereich ist nicht nachholbar, weil pro Kindergartenjahr zumindest ein Bereich bearbeitet werden muss
  (`leeres_jahr_verletzt`).
* **Fortbildung sinkt nach zwei Jahren** von zehn auf vier Stunden (`fortbildung_stunden`).

## Geltungsbeginn

§ 3b in dieser Fassung gilt seit 30. Juli 2019, § 14b seit 1. September 2026. Die Funktionen geben für frühere Tage `none`.
Ob Konzepte aus der Zeit davor auf den Prozess angerechnet werden, sagt der gelesene Text nicht.

## Lesart

* **„mit drei Jahren“:** ab der Vollendung des dritten Lebensjahres, gerechnet als dritter Geburtstag (bei Geburt am 29. Februar
  der 28. Februar).
* **Reihenfolge:** Die Bereiche lit a bis e sind nacheinander; jedes Jahr mindestens einer. Wer in einem Jahr mehrere
  bearbeitet, darf trotzdem in keinem späteren Jahr ohne Bereich bleiben, solange noch Bereiche offen sind.
* **Jahre der Bestellung:** Jahr 1 ist das erste Jahr der Bestellung; ob Kalender- oder Bestellungsjahr, sagt der Text nicht.

## Rechtsprechung

RIS-Suche nach dem Gesetzestitel bei VwGH, LVwG und VfGH (29. 12. 2026): keine Rechtssätze.
Ebenso ohne Treffer: die Abfragen nach den Normkürzeln ‚K-KBBG‘ und ‚K-KBG‘ bei VwGH, LVwG und VfGH (29. 12. 2026).

## Nicht modelliert

* Ob die Einrichtung in den Anwendungsbereich fällt (§ 1 Abs 3: etwa Praxiskindergärten, ganztägige Schulen, bloß stundenweise
  Betreuung): Die Funktionen setzen eine Einrichtung nach § 1 voraus.
* § 3b Abs 3 Satz 3 (letzte Feststellung „am Ende des letzten Kindergartenjahres“: kein bestimmter Tag).
* § 3b Abs 2, 5, 6 (slowenische Volksgruppe) und 7 (Verordnung).
* § 14b Abs 1 bis 4 und 7 (Inhalt des Konzepts, Umsetzungsplan, Information der Landesregierung).
* Die Anrechnung der Fortbildung auf § 12 (§ 14b Abs 6 letzter Satz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3b, 14b K-KBBG (Kärnten): Sprachstandsfeststellung, Sprachförderung, Kinderschutzkonzept in fünf Jahren, Fortbildung | `fruehesteFeststellung`, `planEingehalten`, `fortbildungMindestStunden`

namespace AustrianLawLean.KKBBG.Kinderschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 3b -/

/-- Erster Tag der Fassung LKT40013106. -/
def sprachBeginn : Datum := ⟨2019, 7, 30⟩

/-- § 3b Abs 3: der früheste Tag der ersten Sprachstandsfeststellung: Eintritt in die erste Einrichtung, frühestens der dritte
Geburtstag. `none` vor der Fassung. -/
def fruehesteFeststellung (eintritt geburt : Datum) : Option Datum :=
  if Datum.lt eintritt sprachBeginn then none
  else some (if Datum.lt eintritt (geburt.plusJahre 3) then geburt.plusJahre 3 else eintritt)

/-- § 3b Abs 1 und Abs 3 Satz 2: Muss in der Einrichtung gefördert werden? Ab dem vierten Geburtstag jedenfalls, bei bei der
Sprachstandsfeststellung festgestelltem Förderbedarf auch früher. Sonst `offen`: Abs 1 nennt eine Untergrenze, und Abs 2 (Kinder
mit mangelnden Deutschkenntnissen, von Beginn der Betreuung an) ist nicht modelliert. -/
def foerderungPflichtAbAlter (tag geburt : Datum) (inEinrichtung schuleingetreten bedarfFestgestellt : Bool) : Wertung :=
  if !inEinrichtung || schuleingetreten then .nein
  else if Datum.le (geburt.plusJahre 4) tag || bedarfFestgestellt then .ja
  else .offen

/-- § 3b Abs 4: Kann eine außerordentliche Sprachstandsfeststellung den weggefallenen Förderbedarf feststellen? `ja` während des
Kindergartenjahres bei begründeter Annahme; sonst `offen`, weil Abs 4 nur eine Befugnis gibt und zu den anderen Fällen schweigt. -/
def ausserordentlicheMoeglich (imKindergartenjahr : Bool) (begruendeteAnnahme : Wertung) : Wertung :=
  if imKindergartenjahr && begruendeteAnnahme == .ja then .ja else .offen

/-! ## § 14b -/

/-- Erster Tag der Fassung LKT40021362. -/
def konzeptBeginn : Datum := ⟨2026, 9, 1⟩

/-- § 14b Abs 3: die fünf Bereiche in der vorgesehenen Reihenfolge. -/
def bereiche : List String :=
  ["Sensibilisierung", "Standards", "Risiko- und Potentialanalyse", "Beteiligung und Beschwerde", "Handlungsplan"]

/-- § 14b Abs 5: Ist der Prozess bis zum Ende seines `jahr`-ten Kindergartenjahres eingehalten? `jeJahr` sind die Bereiche, die
in jedem Jahr bearbeitet wurden, gezählt in der vorgesehenen Reihenfolge lit a bis e (eine Zahl steht für die nächsten Bereiche
dieser Reihenfolge). In jedem Jahr mindestens einer, solange noch welche offen sind; am Ende des fünften Jahres
alle. -/
def planEingehalten (stichtag : Datum) (jeJahr : List Nat) : Option Bool :=
  let rec geh (offen : Nat) (nummer : Nat) : List Nat → Bool
    | [] => decide (nummer < 5) || offen == 0
    | n :: rest => (offen == 0 || decide (0 < n)) && geh (offen - n) (nummer + 1) rest
  if Datum.lt stichtag konzeptBeginn then none else some (geh bereiche.length 0 jeJahr)

/-- § 14b Abs 6 lit a, b: Mindeststunden der Fortbildung im `nummer`-ten Jahr der Bestellung (ab 1). `none` für das Jahr 0 und
für einen früheren Stichtag als den 1. September 2026. -/
def fortbildungMindestStunden (stichtag : Datum) (nummer : Nat) : Option Nat :=
  if Datum.lt stichtag konzeptBeginn || nummer = 0 then none else if nummer ≤ 2 then some 10 else some 4

/-! ## Sätze -/

/-- Ein Jahr ohne bearbeiteten Bereich verletzt Abs 5, auch wenn später alle Bereiche nachgeholt werden. -/
theorem leeres_jahr_verletzt :
    planEingehalten ⟨2031, 9, 1⟩ [1, 0, 2, 1, 1] = some false ∧ planEingehalten ⟨2031, 9, 1⟩ [1, 1, 1, 1, 1] = some true := by
  decide

/-- Zehn Stunden in den ersten zwei Jahren, vier ab dem dritten. -/
theorem fortbildung_stunden (t : Datum) (ht : Datum.lt t konzeptBeginn = false) (j : Nat) (h : 3 ≤ j) :
    fortbildungMindestStunden t 1 = some 10 ∧ fortbildungMindestStunden t 2 = some 10 ∧
    fortbildungMindestStunden t j = some 4 := by
  have h0 : j ≠ 0 := by omega
  have h1 : ¬ j ≤ 2 := by omega
  refine ⟨?_, ?_, ?_⟩ <;> simp [fortbildungMindestStunden, ht, h0, h1]

/-! ## Beispiele -/

example : fruehesteFeststellung ⟨2026, 9, 1⟩ ⟨2024, 3, 15⟩ = some ⟨2027, 3, 15⟩ ∧
    fruehesteFeststellung ⟨2026, 9, 1⟩ ⟨2022, 3, 15⟩ = some ⟨2026, 9, 1⟩ ∧
    fruehesteFeststellung ⟨2019, 7, 29⟩ ⟨2015, 1, 1⟩ = none := by decide +kernel
example : foerderungPflichtAbAlter ⟨2027, 3, 15⟩ ⟨2023, 3, 15⟩ true false false = .ja ∧
    foerderungPflichtAbAlter ⟨2027, 3, 14⟩ ⟨2023, 3, 15⟩ true false false = .offen ∧
    foerderungPflichtAbAlter ⟨2027, 3, 14⟩ ⟨2023, 3, 15⟩ true false true = .ja ∧
    foerderungPflichtAbAlter ⟨2035, 1, 1⟩ ⟨2020, 1, 1⟩ true true true = .nein ∧
    foerderungPflichtAbAlter ⟨2027, 3, 15⟩ ⟨2023, 3, 15⟩ false false false = .nein := by decide
example : ausserordentlicheMoeglich true .ja = .ja ∧ ausserordentlicheMoeglich false .ja = .offen ∧
    ausserordentlicheMoeglich true .nein = .offen ∧ ausserordentlicheMoeglich true .offen = .offen := by decide
example : planEingehalten ⟨2026, 9, 1⟩ [5] = some true ∧ planEingehalten ⟨2028, 9, 1⟩ [1, 1] = some true ∧
    planEingehalten ⟨2027, 9, 1⟩ [0] = some false ∧ planEingehalten ⟨2031, 9, 1⟩ [1, 1, 1, 1, 0] = some false ∧
    planEingehalten ⟨2029, 9, 1⟩ [2, 2, 1] = some true ∧ planEingehalten ⟨2026, 8, 31⟩ [5] = none := by decide
example : fortbildungMindestStunden ⟨2027, 1, 1⟩ 0 = none ∧ fortbildungMindestStunden ⟨2026, 8, 31⟩ 3 = none ∧
    fortbildungMindestStunden ⟨2027, 1, 1⟩ 3 = some 4 :=
  ⟨by decide, by decide, (fortbildung_stunden _ (by decide) 3 (by decide)).2.2⟩

end AustrianLawLean.KKBBG.Kinderschutz
