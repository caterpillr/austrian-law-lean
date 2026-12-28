import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Feuerwehrgesetz: Kostenersatz, Entschädigung und Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Feuerwehrgesetz – StFWG (LGBl. Nr. 13/2012; Gesetzesnummer 20000048), Gesamtfassung
abgerufen am 25. Dezember 2026, letzte Änderung LGBl. Nr. 79/2026. Dokumente: § 37 `LST40000607`, § 39
`LST40000609`, § 48 `LST40011176`, § 50 `LST40000620`.

## Geltungsbeginn

§§ 37 und 39 gelten seit 18. Februar 2012 (§ 50); § 48 in der Fassung LGBl. Nr. 87/2013, für die § 50a Abs 1 den
1. Jänner 2014 für § 48 Abs 1 Z 1 und 3 nennt. Für Einsätze und Taten davor geben die Funktionen mit Stichtag `none`; die übrigen haben keinen Stichtag.

**§ 37 Abs 1 StFWG (Auszug):** „… hat jeder, der die Feuerwehr in seinem Interesse in Anspruch nimmt oder in dessen
Interessen die Feuerwehr tätig wird, die dadurch entstehenden Kosten zu ersetzen, es sei denn, die Inanspruchnahme
erfolgt 1. bei Bränden, 2. bei Elementarereignissen oder 3. zur Rettung von Menschen und Tieren bei Unfällen und
Notständen.“
**§ 39 Abs 3 StFWG (Auszug):** „… bis spätestens drei Monate nach Beendigung der Hilfeleistung einzubringen.“
**§ 48 Abs 2 StFWG (Auszug):** „… mit einer Geldstrafe bis zu 3.634 Euro zu bestrafen.“

## Lesarten

* **Abs 1 und Abs 2 nebeneinander:** Die Ausnahmen des § 37 Abs 1 (Brand, Elementarereignis, Rettung) stehen nur in
  Abs 1. Abs 2 (vorsätzliches oder grob fahrlässiges Herbeiführen, Ausrücken ohne hinreichenden Grund) kennt keine
  Ausnahme; wer einen Brand grob fahrlässig verursacht, hat nach Abs 2 zu ersetzen. „Soweit gesetzlich nichts anderes
  festgelegt ist“ (Abs 1) ist eine Eingabe; mit ihr ist die Pflicht nach Abs 1 `offen`, die nach Abs 2 bleibt.
* **Verdienstentgang:** Die drei Monate laufen nach § 32 Abs 2 AVG (Monate) und werden nach § 33 Abs 2 AVG verschoben.

## Nicht modelliert

* § 37 Abs 4 bis 6 (Rechnung, Zweckbindung), § 38 (Berechnung, Tarifordnung; die Beträge stehen in Verordnungen).
* § 39 Abs 3 außer der Frist (Einbringung bei der Gemeinde, bei überörtlichen Einsätzen bei der
  Bezirksverwaltungsbehörde; Entscheidung durch die Bezirksverwaltungsbehörde mit Bescheid).
* §§ 35 und 36 (Kosten der Feuerwehren und Verbände). § 40: `StmkFwG.Funktionen`.
* Ob jemand „vorsätzlich“ oder „grob fahrlässig“ handelt, ob der Grund hinreicht und was ein Elementarereignis ist
  (Wertungen).

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Steiermärkisches Feuerwehrgesetz‘ oder
‚StFWG‘: VwGH 1, LVwG 16, ordentliche Gerichte 1, VfGH 0 Treffer). Nach den Normangaben bzw. dem Gegenstand der Treffer
(Parkgebühren, Informationsfreiheit, Unfallversicherung) legt keine die modellierten Regeln aus. Das Modell folgt dem
Wortlaut.

## Befunde

* **Brand schützt nicht vor grober Fahrlässigkeit (`brand_grob_fahrlaessig`).**
-/

-- Modultabelle: §§ 37, 39, 48 StFWG (Kostenersatz, Verdienstentgang, Strafrahmen) | `brand_grob_fahrlaessig`

namespace AustrianLawLean.StmkFwG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 50: Inkrafttreten. -/
def giltAb : Datum := ⟨2012, 2, 18⟩

/-- § 50a Abs 1: § 48 Abs 1 Z 1 und 3 in der Fassung LGBl. Nr. 87/2013. -/
def giltAbStrafe : Datum := ⟨2014, 1, 1⟩

/-- Die Lage eines Einsatzes (§ 37). -/
structure Einsatzlage where
  /-- Die Person nimmt die Feuerwehr in ihrem Interesse in Anspruch oder die Feuerwehr wird in ihrem Interesse tätig. -/
  inInteresse : Bool
  brand : Wertung
  elementarereignis : Wertung
  rettungMenschOderTier : Wertung
  /-- § 37 Abs 1: eine andere gesetzliche Regelung der Kosten. -/
  anderesGesetz : Bool
  vorsatzOderGrobeFahrlaessigkeit : Wertung := .offen
  /-- § 37 Abs 2 zweiter Fall: Ausrücken ohne hinreichenden Grund bedingt oder veranlasst. -/
  ohneHinreichendenGrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Ersatzpflicht des Begünstigten; nicht bei Brand, Elementarereignis oder Rettung. Legt ein anderes Gesetz
etwas fest („soweit gesetzlich nichts anderes festgelegt ist“), sagt § 37 nichts darüber, ob zu zahlen ist: `offen`. -/
def ersatzAbs1 (l : Einsatzlage) : Wertung :=
  if l.anderesGesetz then .offen else
  Wertung.und (Wertung.ofBool l.inInteresse)
    (Wertung.nicht (Wertung.oder l.brand (Wertung.oder l.elementarereignis l.rettungMenschOderTier)))

/-- § 37 Abs 2: Ersatz der Kosten und Schäden durch den Verursacher. -/
def ersatzAbs2 (l : Einsatzlage) : Wertung :=
  Wertung.oder l.vorsatzOderGrobeFahrlaessigkeit l.ohneHinreichendenGrund

/-- § 37 Abs 1 und 2: Muss die Person Kosten ersetzen? Vor dem 18. Februar 2012 `none`. -/
def ersatzpflicht (l : Einsatzlage) (einsatz : Datum) : Option Wertung :=
  if Datum.lt einsatz giltAb then none else some (Wertung.oder (ersatzAbs1 l) (ersatzAbs2 l))

/-- § 37 Abs 3: Die Gemeinde des Einsatzortes ersetzt dem Kostenträger einer anderen Feuerwehr die beim Einsatz
verbrauchten Sondereinsatzmittel, soweit kein Dritter nach Abs 1 oder 2 ersatzpflichtig ist. `nein` heißt nur: kein
Ersatz nach Abs 3. -/
def gemeindeErsetztSondermittel (andereFeuerwehr verbraucht : Bool) (dritterPflichtig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (andereFeuerwehr && verbraucht)) (Wertung.nicht dritterPflichtig)

inductive Ersatzschuldner where
  | gemeindeDesEinsatzes
  | land
  deriving DecidableEq, Repr

/-- § 39 Abs 2: Wer ersetzt Verdienstentgang und Sachschaden? Nur Mitglieder Freiwilliger Feuerwehren, für
Betriebsfeuerwehren nur beim Einsatz außerhalb des Betriebes, und nur für Schäden aus Einsätzen nach § 2 Abs 1 und 3
(nicht aus Übungen und Ausbildung nach Abs 2). `none` ohne Anspruch. -/
def entschaedigungsSchuldner (freiwilligeFeuerwehr betriebsfeuerwehrAusserhalb einsatzNachAbs1Oder3 ueberoertlich : Bool) :
    Option Ersatzschuldner :=
  if (freiwilligeFeuerwehr || betriebsfeuerwehrAusserhalb) && einsatzNachAbs1Oder3 then
    some (if ueberoertlich then .land else .gemeindeDesEinsatzes)
  else none

/-- § 39 Abs 3 mit §§ 32 Abs 2, 33 Abs 2 AVG: letzter Tag der drei Monate nach Beendigung der Hilfeleistung.
Berührt die Frist die Zeit vom 22. März bis 30. April 2020, in der das COVID-19-VwBG Fristen für verfahrenseinleitende
Anträge hemmt („nicht eingerechnet“, § 2) und Fristen in anhängigen Verfahren unterbricht (§ 1), und ist nicht geklärt,
was hier gilt: `none`; ebenso vor dem 18. Februar 2012. -/
def antragsfristEnde (ende : Datum) : Option Datum :=
  if Datum.lt ende giltAb then none else
  if Datum.le ende ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeAvg33 (Datum.plusMonate ende 3)) then none
  else some (fristendeAvg33 (Datum.plusMonate ende 3))

/-- § 48 Abs 1 Z 1 bis 3. -/
inductive Delikt where
  /-- Anordnungen und Auflagen aus Bescheiden nach § 10 nicht eingehalten. -/
  | auflageNichtEingehalten
  /-- Alarmierung mutwillig veranlasst. -/
  | mutwilligeAlarmierung
  /-- Uniformen, Dienstgrade oder Korpsabzeichen ohne schriftliche Zustimmung für andere Zwecke verwendet. -/
  | abzeichenOhneZustimmung
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Höchststrafe in Cent; vor dem 1. Jänner 2014 `none`. -/
def hoechststrafe (_ : Delikt) (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAbStrafe then none else some 363400

/-! ## Sätze -/

/-- **Brand schützt nicht:** auch bei Brand haftet, wer ihn grob fahrlässig oder vorsätzlich herbeiführt (Abs 2). -/
theorem brand_grob_fahrlaessig (l : Einsatzlage) (d : Datum) (h : Datum.lt d giltAb = false)
    (hg : l.vorsatzOderGrobeFahrlaessigkeit = .ja) : ersatzpflicht l d = some .ja := by
  unfold ersatzpflicht ersatzAbs2
  rw [h, hg]
  simp only [Bool.false_eq_true, ite_false, Option.some.injEq]
  cases ersatzAbs1 l <;> cases l.ohneHinreichendenGrund <;> rfl

/-- Bei Brand, Elementarereignis oder Rettung, ohne Vorsatz oder grobe Fahrlässigkeit, mit hinreichendem Grund und ohne
anderes Gesetz besteht keine Ersatzpflicht. -/
theorem brand_ohne_verschulden (l : Einsatzlage) (d : Datum) (h : Datum.lt d giltAb = false)
    (hb : l.brand = .ja ∨ l.elementarereignis = .ja ∨ l.rettungMenschOderTier = .ja)
    (hv : l.vorsatzOderGrobeFahrlaessigkeit = .nein) (hg : l.ohneHinreichendenGrund = .nein) (ha : l.anderesGesetz = false) :
    ersatzpflicht l d = some .nein := by
  unfold ersatzpflicht ersatzAbs2 ersatzAbs1
  rw [h, hv, hg, ha]
  simp only [Bool.false_eq_true, ite_false, Option.some.injEq]
  rcases hb with hb | hb | hb <;> rw [hb] <;> cases Wertung.ofBool l.inInteresse <;>
    cases l.brand <;> cases l.elementarereignis <;> cases l.rettungMenschOderTier <;> rfl

example : ersatzpflicht ⟨true, .ja, .nein, .nein, false, .ja, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ersatzpflicht ⟨true, .ja, .nein, .nein, false, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ersatzpflicht ⟨true, .nein, .nein, .nein, false, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ersatzpflicht ⟨false, .nein, .nein, .nein, false, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ersatzpflicht ⟨true, .nein, .nein, .nein, true, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    ersatzpflicht ⟨true, .nein, .nein, .nein, false, .nein, .nein⟩ ⟨2012, 2, 17⟩ = none := by decide

example : gemeindeErsetztSondermittel true true .nein = .ja ∧ gemeindeErsetztSondermittel true true .ja = .nein ∧
    gemeindeErsetztSondermittel true true .offen = .offen ∧ gemeindeErsetztSondermittel false true .nein = .nein ∧
    gemeindeErsetztSondermittel true false .nein = .nein := by decide

/-- Beim überörtlichen Einsatz zahlt das Land, sonst die Gemeinde; ein Betriebsfeuerwehrmitglied im Betrieb hat keinen
Anspruch nach § 39 Abs 2. -/
theorem schuldner_beispiele_stmk :
    entschaedigungsSchuldner true false true false = some .gemeindeDesEinsatzes ∧
    entschaedigungsSchuldner true false true true = some .land ∧
    entschaedigungsSchuldner false true true true = some .land ∧
    entschaedigungsSchuldner true false false false = none ∧
    entschaedigungsSchuldner false false true false = none := by decide

/-- **Frist am freien Tag:** Ende der Hilfeleistung am 25. September 2026, drei Monate führen auf den 25. Dezember; die
Frist endet am Montag, 28. Dezember. -/
theorem antragsfrist_beispiel :
    antragsfristEnde ⟨2026, 9, 25⟩ = some ⟨2026, 12, 28⟩ ∧ antragsfristEnde ⟨2027, 1, 15⟩ = some ⟨2027, 4, 15⟩ ∧
    antragsfristEnde ⟨2020, 1, 15⟩ = none ∧ antragsfristEnde ⟨2019, 12, 21⟩ = none ∧ antragsfristEnde ⟨2011, 1, 3⟩ = none ∧ antragsfristEnde ⟨2020, 5, 4⟩ = some ⟨2020, 8, 4⟩ := by
  decide +kernel

example : hoechststrafe .mutwilligeAlarmierung ⟨2027, 1, 1⟩ = some 363400 ∧
    hoechststrafe .abzeichenOhneZustimmung ⟨2013, 12, 31⟩ = none := by decide

end AustrianLawLean.StmkFwG.Pflichten
