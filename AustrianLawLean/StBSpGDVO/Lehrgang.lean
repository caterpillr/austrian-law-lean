import AustrianLawLean.StBSpGDVO.Ausbildung

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Kurse, Mindestdauern und Praxis (§§ 4 bis 6, 15, 22, 29)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“), Gesamtfassung abgerufen am 29. Dezember 2026,
in Kraft seit 13. November 2023 (§ 45). Die Paragraphen dieses Moduls: § 4 (`LST40031400`), § 5 (`LST40031401`), § 6
(`LST40031402`), § 15 (`LST40031411`), § 22 (`LST40031418`), § 29 (`LST40031425`).

Zitate (wörtlich):
* **§ 4 Abs 1 Z 1**: „die gesamte Felsausbildung hat mindestens 17 Tage alpines Klettern und mindestens 8 Tage Sportklettern zu umfassen“
* **§ 4 Abs 1 Z 2**: „die Hochtourenausbildung hat mindestens 18 Tage, die Steileisausbildung mindestens 8 Tage zu umfassen“
* **§ 4 Abs 1 Z 3**: „Die Schitechnik hat mindestens zehn Tage, der Skihochtourenkurs 8 Tage und die Skihochtourendurchquerung 6 Tage zu betragen“
* **§ 4 Abs 1 Z 4**: „Freeriden im Ausmaß von mindestens 7 Tagen“
* **§ 6 Abs 2**: „eine mindestens 14-tägige Praxis (zur Hälfte im Sommer und im Winter)“
* **§ 15 Abs 1**: „Die Gesamtdauer des Ausbildungslehrganges hat mindestens 18 Tage zu betragen.“
* **§ 15 Abs 2**: „eine mindestens 14-tägige Praxis unter der unmittelbaren Leitung und Aufsicht einer Canyoningführerin/eines Canyoningführers“
* **§ 22 Abs 1**: „Der Ausbildungslehrgang kann nur nach positiver Eingangsprüfung absolviert werden.“
* **§ 22 Abs 2**: „dauert mindestens 21 Tage“
* **§ 22 Abs 3**: „mindestens 40 Unterrichtseinheiten zu je 50 Minuten“
* **§ 29 Abs 1**: „Die Gesamtdauer des Ausbildungslehrganges hat mindestens 16 Tage zu betragen. Nach Absolvierung des Sommerteils ist eine siebentägige Praxis (eingeschränkt auf Sommerführungen) nachzuweisen.“

RIS-Judikatur: Abfragen nach „StBSpG-DVO“ (LVwG) und „StBSpG“ (VwGH) am 30. Dezember 2026, je null Rechtssätze.

## Geltungsbeginn

§ 45: Inkrafttreten mit dem Tag der Kundmachung, 13. November 2023 (`Ausbildung.fassungAb`). Die Funktionen dieses Moduls beschreiben den
Wortlaut dieser Fassung; einen Stichtag führt `lehrgangEinhaltAm`, davor keine Aussage. Übergangsbestimmungen enthält die Verordnung nicht.

## Annahmen und Lesarten

1. **Zuordnung der Kurse (§§ 5, 6) zu den Fächern des § 4** ist eine Lesart nach den Kursnamen: „Sportklettern“ zum Sportklettern,
   „Felsklettern I“ und „Felsklettern II“ zum alpinen Klettern, „Hochtouren I/II“ zur Hochtourenausbildung, „Eisfallklettern“ zur
   Steileisausbildung, „Schitechnik I/II“ zur Schitechnik, „Schihochtouren“ zum Skihochtourenkurs, „Schihochtouren-Durchquerung“ zur
   Durchquerung, „Freeriden“ zum Freeride. Der Theoriekurs und der Kurs „Schitouren“ zählen bei keinem dieser Mindestmaße mit.
2. **„Tage“** sind Ausbildungstage, als ganze Zahlen geliefert (Eingabe).
3. **§ 6 Abs 2 „zur Hälfte im Sommer und im Winter“**: Bei genau gleichen Teilen (mindestens 14 Tage zusammen) ist das Erfordernis erfüllt;
   sind Sommer oder Winter unter sieben Tagen, nicht. Ungleiche Teile mit je mindestens sieben Tagen lässt der
   Wortlaut offen (`offen`), ebenso eine noch fehlende Bestätigung. Gegenlesart: Bei einem Mindestmaß schadet der Überschuss nicht (8 und 7
   Tage enthalten 7 und 7); dann wäre das Ergebnis `ja`.
4. **§ 22 Abs 4** nennt nur eine hinreichende Bedingung („gilt dieser Ausbildungsabschnitt als erfolgreich besucht“); fehlt eine
   Voraussetzung, sagt der Satz nichts (`offen`). Die Mindestdauer des Abschnitts (neun Tage) ist als Voraussetzung mitgezählt (Lesart).
5. **§ 15 Abs 1** knüpft den Status an die erfolgreiche Absolvierung des ersten, 8 Tage umfassenden Kursteiles.
6. **„im Ausmaß von“ (§ 6 Abs 1 Z 2 bis 5)** ohne „mindestens“ wird wie Z 1 und § 5 als Mindestmaß gelesen (§ 7 spricht von mindestens).

## Nicht modelliert

* Die Lehrstoffe der §§ 3, 4 Abs 1 und 2, 13, 14, 20, 21, 27, 28 (Katalog: was gelernt wird).
* § 5 Z 1 bis 8 und § 6 Abs 1: Prüfungsinhalte und Schwierigkeitsgrade je Kurs (Prüfungsaufgaben), die Reihenfolge der Kurse.
* § 4 Abs 3 (positiver Abschluss der praktischen Ausbildung als Zulassungsvoraussetzung) steht in `StBSpGDVO/Pruefung.lean` als Eingabe.
* § 29 Abs 2 (Aufteilung des Lehrstoffs auf Winter- und Sommerteil, soweit zweckmäßig).
-/
-- Modultabelle: §§ 4 bis 6, 15, 22, 29 StBSpG-DVO (Kurse, Mindestdauern, Praxis) | `stmk_fachmindestmasse_gedeckt`, `stmk_plan_reicht_fuer_dauern`

namespace AustrianLawLean.StBSpGDVO.Lehrgang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StBSpGDVO.Ausbildung

/-- Die dreizehn Kurse der Berg- und Schiführerausbildung: acht für die Anwärter (§ 5), fünf weiterführende (§ 6 Abs 1). -/
inductive Kurs where
  | sportklettern | schitechnik1 | schitouren | schihochtouren | felsklettern1 | eisfallklettern | schitechnik2 | hochtouren1
  | felsklettern2 | theorie | freeriden | durchquerung | hochtouren2
  deriving DecidableEq, Repr

/-- § 5 Z 1 bis 8 und § 6 Abs 1 Z 1 bis 5: das Mindestausmaß jedes Kurses in Tagen. -/
def Kurs.mindestTage : Kurs → Nat
  | .sportklettern => 8
  | .schitechnik1 => 5
  | .schitouren => 8
  | .schihochtouren => 8
  | .felsklettern1 => 10
  | .eisfallklettern => 8
  | .schitechnik2 => 5
  | .hochtouren1 => 8
  | .felsklettern2 => 7
  | .theorie => 3
  | .freeriden => 7
  | .durchquerung => 6
  | .hochtouren2 => 10

/-- Die Mindestmaße des § 4 Abs 1 Z 1 bis 4 für die Fächer der praktischen Ausbildung. -/
inductive Fach where
  | alpinesKlettern | sportklettern | hochtouren | steileis | schitechnik | schihochtourenkurs | durchquerung | freeride
  deriving DecidableEq, Repr

/-- § 4 Abs 1: die Mindesttage je Fach. -/
def Fach.mindestTage : Fach → Nat
  | .alpinesKlettern => 17
  | .sportklettern => 8
  | .hochtouren => 18
  | .steileis => 8
  | .schitechnik => 10
  | .schihochtourenkurs => 8
  | .durchquerung => 6
  | .freeride => 7

/-- Die Kurse, die zu einem Fach zählen (Kopf, Lesart 1). -/
def Fach.kurse : Fach → List Kurs
  | .alpinesKlettern => [.felsklettern1, .felsklettern2]
  | .sportklettern => [.sportklettern]
  | .hochtouren => [.hochtouren1, .hochtouren2]
  | .steileis => [.eisfallklettern]
  | .schitechnik => [.schitechnik1, .schitechnik2]
  | .schihochtourenkurs => [.schihochtouren]
  | .durchquerung => [.durchquerung]
  | .freeride => [.freeriden]

/-- Die acht Kurse der Anwärterausbildung (§ 5). -/
def anwaerterKurse : List Kurs :=
  [.sportklettern, .schitechnik1, .schitouren, .schihochtouren, .felsklettern1, .eisfallklettern, .schitechnik2, .hochtouren1]

/-- Die fünf weiterführenden Kurse (§ 6 Abs 1). -/
def weiterfuehrendeKurse : List Kurs := [.felsklettern2, .theorie, .freeriden, .durchquerung, .hochtouren2]

/-- Die Summe der Tage eines Kursplans über eine Liste von Kursen. -/
def tageVon (plan : Kurs → Nat) (kurse : List Kurs) : Nat := (kurse.map plan).sum

/-- Ein Kursplan hält bei jedem Kurs das Mindestausmaß ein (§ 5 und § 6 Abs 1). -/
def planEinhaelt (plan : Kurs → Nat) : Prop := ∀ k : Kurs, k.mindestTage ≤ plan k

/-- Stichtagsfassung: vor dem Inkrafttreten (13. November 2023) keine Aussage. -/
def lehrgangEinhaltAm (stichtag : Datum) (plan : Kurs → Nat) (k : Kurs) : Option Bool :=
  if Datum.lt stichtag fassungAb then none else some (decide (k.mindestTage ≤ plan k))

/-- **Satz (Fächer gedeckt):** Halten die Kurse ihre Mindestdauern ein, sind alle acht Mindestmaße des § 4 Abs 1 erreicht. -/
theorem stmk_fachmindestmasse_gedeckt (plan : Kurs → Nat) (h : planEinhaelt plan) (f : Fach) :
    f.mindestTage ≤ tageVon plan f.kurse := by
  have h1 := h .felsklettern1
  have h2 := h .felsklettern2
  have h3 := h .sportklettern
  have h4 := h .hochtouren1
  have h5 := h .hochtouren2
  have h6 := h .eisfallklettern
  have h7 := h .schitechnik1
  have h8 := h .schitechnik2
  have h9 := h .schihochtouren
  have h10 := h .durchquerung
  have h11 := h .freeriden
  simp only [Kurs.mindestTage] at h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
  cases f <;> simp only [Fach.mindestTage, Fach.kurse, tageVon, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] <;>
    omega

/-- **Satz (Fachmindestmaße sind knapp):** Die Summen der Mindestdauern der zugeordneten Kurse sind genau die Mindestmaße des § 4 Abs 1. Kein Fach
hat über die Kurse hinaus Spielraum (Lesart 1). -/
theorem stmk_fachmindestmasse_knapp (f : Fach) : tageVon Kurs.mindestTage f.kurse = f.mindestTage := by
  cases f <;> rfl

/-- **Satz (Ausbildungsdauern):** Die Mindestdauern der Kurse ergeben 60 Tage für die Anwärterausbildung (genau das Mindestmaß des § 7) und 33 Tage
für die weiterführende Ausbildung, drei mehr als die 30 Tage des § 7. -/
theorem stmk_summen_der_kurse :
    tageVon Kurs.mindestTage anwaerterKurse = 60 ∧ tageVon Kurs.mindestTage weiterfuehrendeKurse = 33 := by
  decide

/-- **Satz (Kurse genügen):** Ein Plan, der jeden Kurs einhält, erfüllt `Ausbildung.dauerOk` mit den Summen seiner Kurse. -/
theorem stmk_plan_reicht_fuer_dauern (plan : Kurs → Nat) (h : planEinhaelt plan) :
    dauerOk (tageVon plan anwaerterKurse) (tageVon plan weiterfuehrendeKurse) = true := by
  have a1 := h .sportklettern
  have a2 := h .schitechnik1
  have a3 := h .schitouren
  have a4 := h .schihochtouren
  have a5 := h .felsklettern1
  have a6 := h .eisfallklettern
  have a7 := h .schitechnik2
  have a8 := h .hochtouren1
  have w1 := h .felsklettern2
  have w2 := h .theorie
  have w3 := h .freeriden
  have w4 := h .durchquerung
  have w5 := h .hochtouren2
  simp only [Kurs.mindestTage] at a1 a2 a3 a4 a5 a6 a7 a8 w1 w2 w3 w4 w5
  simp only [dauerOk, tageVon, anwaerterKurse, weiterfuehrendeKurse, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Bool.and_eq_true, decide_eq_true_eq]
  omega

/-! ## Praxis -/

/-- § 6 Abs 2: die Praxis ab dem Anwärterstatus. `aufsicht` meint die Leitung und Aufsicht einer Berg- und Schiführerin oder eines
Berg- und Schiführers, `bestaetigt` die ausgestellte Bestätigung; fehlt sie, ist der Nachweis noch offen. -/
def bergfuehrerPraxis (sommerTage winterTage : Nat) (abAnwaerter aufsicht bestaetigt : Bool) : Wertung :=
  if !abAnwaerter || !aufsicht then .nein
  else if sommerTage < 7 || winterTage < 7 then .nein
  else if sommerTage == winterTage && bestaetigt then .ja
  else .offen

/-- § 15 Abs 2: Canyoningpraxis, mindestens 14 Tage unter unmittelbarer Leitung und Aufsicht. -/
def canyoningPraxisOk (tage : Nat) (unmittelbareAufsicht : Bool) : Bool := 14 ≤ tage && unmittelbareAufsicht

/-- § 15 Abs 1: die Gesamtdauer des Canyoningführerlehrganges beträgt mindestens 18 Tage. -/
def canyoningLehrgangOk (tage : Nat) : Bool := 18 ≤ tage

/-- § 15 Abs 1: den Status Canyoningführeranwärter erwirbt, wer den ersten, 8 Tage umfassenden Kursteil erfolgreich absolviert hat. Die Zahl
der Tage ist die dieses ersten Teils; hat er nicht 8 Tage, ist er nicht der vorgesehene (keine Aussage). -/
def canyoningAnwaerterStatus (ersterTeilTage : Nat) (erfolgreich : Bool) : Option Bool :=
  if ersterTeilTage == 8 then some erfolgreich else none

/-- § 22 Abs 1: der Sportkletterlehrerlehrgang kann nur nach positiver Eingangsprüfung absolviert werden; dabei ist zumindest das Niveau 6b+
(On-Sight) und die Beherrschung der Seil- und Sicherungstechnik nachzuweisen. Notwendige Bedingung. -/
def eingangspruefungSportklettern (onSight6bPlus seilUndSicherung : Bool) : Bool := onSight6bPlus && seilUndSicherung

/-- § 22 Abs 2: der Sportkletterlehrerlehrgang dauert mindestens 21 Tage. -/
def sportkletterLehrgangOk (tage : Nat) : Bool := 21 ≤ tage

/-- § 22 Abs 3: mindestens 40 Unterrichtseinheiten zu je 50 Minuten an Sportkletterkursen unter Aufsicht einer oder eines Befugten. Die Länge jeder
Einheit ist Eingabe; kürzere Einheiten zählen nicht. -/
def sportkletterPraxisOk (einheitenMinuten : List Nat) (unterAufsicht : Bool) : Bool :=
  unterAufsicht && 40 ≤ (einheitenMinuten.filter (fun m => 50 ≤ m)).length

/-- § 22 Abs 4: wann der Ausbildungsabschnitt der Sportkletterlehreranwärterinnen und -anwärter als erfolgreich besucht gilt. -/
def anwaerterAbschnittBesucht (tage : Nat) (verlaufPositiv theorieBestanden lehrauftrittPositiv : Bool) : Wertung :=
  if 9 ≤ tage && verlaufPositiv && theorieBestanden && lehrauftrittPositiv then .ja else .offen

/-- § 29 Abs 1: Bergwanderführerlehrgang mindestens 16 Tage. -/
def bergwanderLehrgangOk (tage : Nat) : Bool := 16 ≤ tage

/-- § 29 Abs 1 Satz 3: nach dem Sommerteil eine siebentägige Praxis, eingeschränkt auf Sommerführungen. -/
def bergwanderPraxisOk (tage : Nat) (nachSommerteil nurSommerfuehrungen : Bool) : Bool :=
  7 ≤ tage && nachSommerteil && nurSommerfuehrungen

/-! ## Beispiele -/

/-- Ein Plan, der bei jedem Kurs genau das Mindestmaß hat. -/
def musterPlan : Kurs → Nat := Kurs.mindestTage

theorem musterPlan_einhaelt : planEinhaelt musterPlan := fun _ => Nat.le_refl _

example : tageVon musterPlan anwaerterKurse = 60 ∧ dauerOk 60 33 = true := by decide

example : tageVon musterPlan Fach.schitechnik.kurse = 10 := by decide

/-- Ein Plan mit nur 9 Tagen Felsklettern I hält § 4 Abs 1 Z 1 nicht ein (16 statt 17 Tage alpines Klettern). -/
def kurzerPlan : Kurs → Nat := fun k => if k = .felsklettern1 then 9 else k.mindestTage

example : tageVon kurzerPlan Fach.alpinesKlettern.kurse = 16 := by decide

example : lehrgangEinhaltAm ⟨2023, 11, 12⟩ musterPlan .theorie = none := by decide

example : lehrgangEinhaltAm ⟨2023, 11, 13⟩ kurzerPlan .felsklettern1 = some false := by decide

example : lehrgangEinhaltAm ⟨2023, 11, 13⟩ musterPlan .felsklettern1 = some true := by decide

example : bergfuehrerPraxis 7 7 true true true = .ja := by decide

example : bergfuehrerPraxis 6 8 true true true = .nein := by decide

example : bergfuehrerPraxis 8 7 true true true = .offen := by decide

example : bergfuehrerPraxis 7 7 true false true = .nein := by decide

example : canyoningPraxisOk 13 true = false ∧ canyoningPraxisOk 14 true = true ∧ canyoningPraxisOk 14 false = false := by decide

example : canyoningLehrgangOk 17 = false ∧ canyoningLehrgangOk 18 = true := by decide

example : canyoningAnwaerterStatus 8 true = some true ∧ canyoningAnwaerterStatus 7 true = none := by decide

example : eingangspruefungSportklettern true true = true ∧ eingangspruefungSportklettern true false = false := by decide

example : sportkletterLehrgangOk 20 = false ∧ sportkletterLehrgangOk 21 = true := by decide

example : sportkletterPraxisOk (List.replicate 40 50) true = true := by decide

example : sportkletterPraxisOk (List.replicate 39 50 ++ [49]) true = false := by decide

example : sportkletterPraxisOk (List.replicate 40 50) false = false := by decide

example : anwaerterAbschnittBesucht 9 true true true = .ja ∧ anwaerterAbschnittBesucht 8 true true true = .offen := by decide

example : bergwanderLehrgangOk 15 = false ∧ bergwanderLehrgangOk 16 = true := by decide

example : bergwanderPraxisOk 7 true true = true ∧ bergwanderPraxisOk 6 true true = false := by decide

end AustrianLawLean.StBSpGDVO.Lehrgang
