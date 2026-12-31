import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gutsangestelltengesetz: Dienstwohnung nach Kündigung, Tod und vorzeitiger Auflösung (§§ 21, 23, 27)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 21 (`NOR12092524`), § 23 (`NOR12092527`), § 27 (`NOR12092531`) (alle seit 1. 11. 1923; im RIS ist keine andere
Fassung dieser Paragraphen eingetragen).

Zitate (Wortlaut der Fassung):

* **§ 21 Abs 2:** „Kranke und Wöchnerinnen dürfen zur gänzlichen Räumung der Wohnung nicht verhalten werden, solange sie die
  Wohnung ohne Gefährdung ihrer Gesundheit nicht verlassen können.“
* **§ 23 Abs 1:** „so ist die Wohnung, wenn der Dienstnehmer einen eigenen Haushalt führte, binnen einem Monat, sonst binnen
  vierzehn Tagen nach dessen Tode zu räumen.“
* **§ 23 Abs 2:** „so kann das Bezirksgericht, in dessen Sprengel die Wohnung liegt, auf Antrag eine Verlängerung der
  Räumungsfrist um höchstens zwei Monate bewilligen. Nur unter besonders berücksichtigungswerten Umständen darf eine weitere
  Verlängerung um höchstens einen Monat bewilligt werden.“
* **§ 23 Abs 5:** „Den gesetzlichen Erben, zu deren Erhaltung der verstorbene Dienstnehmer gesetzlich verpflichtet war, gebührt,
  unbeschadet des Anspruches gemäß § 22, Absatz 6, das Entgelt des Dienstnehmers noch durch einen Monat vom Todestage des
  Dienstnehmers.“
* **§ 27:** „Bei vorzeitiger Auflösung des Dienstverhältnisses hat der Dienstnehmer die Dienstwohnung, wenn er keinen eigenen
  Haushalt führt, binnen drei Tagen, sonst binnen vierzehn Tagen zu räumen.“

## Lesarten

* Das Ende einer Räumungsfrist, das auf einen Samstag, Sonntag oder Feiertag fällt, rückt auf den nächsten Werktag (Art 5
  EuFrÜb, `Fristende`; der Karfreitag bleibt offen).
* Die Verlängerung des Abs 2 schließt an das Ende der ursprünglichen Frist an. Bei eigenem Haushalt lässt sich das höchste Ende als
  drei bzw. vier Monate ab dem Todestag oder als zwei bzw. drei Monate ab dem Fristende nach einem Monat rechnen; an
  Monatsenden kommt nicht dasselbe heraus (`hoechstesEnde_monatsende`). Dort ist das Ergebnis `offen` zwischen den beiden.
  Ebenso ist offen, ob sie am rechnerischen oder am auf den Werktag verschobenen Ende anschließt.
* § 27 nennt die Fristen „bei vorzeitiger Auflösung“; gezählt wird ab dem Tag der Auflösung.

## Rechtsprechung

Abfrage im RIS (28. 12. 2026): Rechtssätze zum Gutsangestelltengesetz. Zu § 21 nennt RS0038450 (OGH 10. 7. 1952, 4 Ob 91/52)
§ 21: »Die bei einer einverständlichen Auflösung des Dienstverhältnisses getroffene Vereinbarung, daß ein Teil des Entgeltes bei
Räumung der Dienstwohnung fällig wird, ist nicht sittenwidrig.« Zu §§ 23 und 27 führt diese Liste keinen Rechtssatz.

## Geltungsbeginn

Die Paragraphen gelten seit 1. 11. 1923 (§ 42 Abs 1); eine spätere Änderung ist im RIS nicht eingetragen. Die Fristfunktionen
rechnen mit Wochentagen ab dem Jahr 2000: Für einen früheren Stichtag (Todestag, Auflösung) geben sie `none`.

## Fristen im Frühjahr 2020

Die Räumungsfristen sind materiellrechtliche Fristen, keine Fristen für eine Eingabe bei Gericht oder Behörde. Ob Vorschriften
aus Anlass von COVID-19 eine Räumung im Frühjahr 2020 aufgeschoben haben, ist nicht geprüft und nicht gerechnet.

## Nicht modelliert

* § 21 Abs 1 (genügender Teil der Dienstwohnung bei Kündigung, vorzeitige Räumung eines Teils für den Nachfolger): Zumutbarkeit
  nach den Wohnungsverhältnissen, eine Wertung ohne Zahl.
* § 23 Abs 3 (sofortige Räumung eines Teils für den Nachfolger): wie § 21 Abs 1.
* § 23 Abs 4 und § 27 Satz 2: Die Verweisung auf § 21 Abs 2 ist als `darfGaenzlichVerhalten` gerechnet; die auf § 23 Abs 3 nicht.

## Stellen

@nicht-modelliert 10008073/p21/abs1: Zumutbarkeit nach den Wohnungsverhältnissen, eine Wertung ohne Zahl.
@nicht-modelliert 10008073/p23/abs3: wie § 21 Abs 1, Zumutbarkeit.

## Befunde

* **Die Räumungsfristen sind nach Tod und nach vorzeitiger Auflösung sehr verschieden (`raeumungNachTod`,
  `raeumungNachAufloesung`):** Mit eigenem Haushalt hat man nach dem Tod der Person, der die Wohnung überlassen war, einen Monat,
  bei vorzeitiger Auflösung vierzehn Tage; ohne eigenen Haushalt vierzehn bzw. drei Tage.
-/

-- Modultabelle: §§ 21, 23, 27 GutsAG (Dienstwohnung) | `raeumungNachTod`, `raeumungNachAufloesung`, `hoechstesEnde_monatsende`

namespace AustrianLawLean.GutsAG.Dienstwohnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)

/-- Das verschobene Fristende zu einem rechnerischen letzten Tag (Zivilrecht, Art 5 EuFrÜb). -/
def verschoben (d : Datum) : Ende :=
  Regel.zivilrecht.ende (argKalender .offen) d.toTag

/-- **§ 23 Abs 1:** rechnerischer letzter Tag der Räumungsfrist nach dem Tod.
    * @key 10008073/p23/abs1 -/
def todRechnerisch (tod : Datum) (eigenerHaushalt : Bool) : Datum :=
  if eigenerHaushalt then Datum.plusMonate tod 1 else Datum.plusTage tod 14

/-- **§ 23 Abs 1:** Ende der Räumungsfrist nach dem Tod; `stichtag` ist der Todestag (`none` vor 2000).
    * @key 10008073/p23/abs1 -/
def raeumungNachTod (stichtag : Datum) (eigenerHaushalt : Bool) : Option Ende :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ then none else some (verschoben (todRechnerisch stichtag eigenerHaushalt))

/-- **§ 27:** Ende der Räumungsfrist bei vorzeitiger Auflösung: ohne eigenen Haushalt drei Tage, sonst vierzehn; `stichtag` ist
    der Tag der Auflösung (`none` vor 2000).
    * @key 10008073/p27 -/
def raeumungNachAufloesung (stichtag : Datum) (eigenerHaushalt : Bool) : Option Ende :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ then none
  else some (verschoben (Datum.plusTage stichtag (if eigenerHaushalt then 14 else 3)))

/-- **§ 23 Abs 2:** kann die Frist nach Abs 1 überhaupt verlängert werden? Angehörige im gemeinsamen Haushalt, Gefahr der
    Obdachlosigkeit (Wertung) und Antrag sind notwendig; das Gericht „kann“ bewilligen, ein Recht auf die Verlängerung folgt
    daraus nicht (`offen`).
    * @key 10008073/p23/abs2/satz1 -/
def verlaengerungMoeglich (angehoerigeImHaushalt : Bool) (obdachlosigkeit : Wertung) (antrag : Bool) : Wertung :=
  if !angehoerigeImHaushalt || !antrag then .nein
  else match obdachlosigkeit with
    | .nein => .nein
    | _ => .offen

/-- **§ 23 Abs 2:** höchste zulässige Verlängerung in Monaten: zwei, mit besonders berücksichtigungswerten Umständen drei.
    * @key 10008073/p23/abs2 -/
def hoechstMonate (besondereUmstaende : Wertung) : Nat × Nat :=
  match besondereUmstaende with
  | .ja => (3, 3)
  | .nein => (2, 2)
  | .offen => (2, 3)

/-- **§ 23 Abs 2:** das späteste Ende, bis zu dem das Gericht verlängern darf, bei `n` Verlängerungsmonaten (höchstens drei,
    sonst `none`). Ob die Verlängerung am rechnerischen oder am verschobenen Ende der Frist anschließt, ist offen (beide
    Rechenwege); bei eigenem Haushalt kommt das Zählen ab dem Todestag dazu (Lesart). Die „weitere Verlängerung um höchstens einen
    Monat“ kann auch am verschobenen Ende der ersten anschließen.
    * @key 10008073/p23/abs2 -/
def hoechstesEnde (stichtag : Datum) (eigenerHaushalt : Bool) (n : Nat) : Option Ende :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ || decide (3 < n) then none else some <|
  let frist := todRechnerisch stichtag eigenerHaushalt
  let anschluss := verschoben (Datum.plusMonate frist n)
  let spaeter := verschoben (Datum.plusMonate (Datum.plusTage frist ((verschoben frist).spaet - frist.toTag)) n)
  let direkt := if eigenerHaushalt then verschoben (Datum.plusMonate stichtag (1 + n)) else anschluss
  -- bei drei Monaten schließt der dritte an das verschobene Ende der ersten Verlängerung an (zwei Schritte)
  let zweistufig := fun (start : Datum) =>
    let a := Datum.plusMonate start 2
    let b := Datum.plusMonate (Datum.plusTage a ((verschoben a).spaet - a.toTag)) 1
    (verschoben b).spaet
  let stufen := if n = 3 then
      max (zweistufig frist) (max (zweistufig (Datum.plusTage frist ((verschoben frist).spaet - frist.toTag)))
        (if eigenerHaushalt then zweistufig (Datum.plusMonate stichtag 1) else zweistufig frist))
    else anschluss.spaet
  Ende.aus (min anschluss.frueh (min spaeter.frueh direkt.frueh))
    (max stufen (max anschluss.spaet (max spaeter.spaet direkt.spaet)))

/-- **§ 23 Abs 5:** Entgelt für einen Monat vom Todestag an die gesetzlichen Erben, zu deren Erhaltung die verstorbene Person
    verpflichtet war; sonst nichts.
    * @key 10008073/p23/abs5 -/
def sterbeEntgeltCent (unterhaltsberechtigteErben : Bool) (monatsentgeltCent : Nat) : Nat :=
  if unterhaltsberechtigteErben then monatsentgeltCent else 0

/-- **§ 21 Abs 2** (nach § 23 Abs 4 und § 27 Satz 2 auch dort): darf die kranke Person oder Wöchnerin zur gänzlichen Räumung
    verhalten werden? Krank oder Wöchnerin und ein Verlassen nur mit Gesundheitsgefahr: nein. `gefahr` ist eine Wertung.
    Andere Gründe gegen eine Räumung sind hier nicht geprüft (`ja` heißt: dieser Absatz steht nicht entgegen).
    * @key 10008073/p21/abs2
    * @key 10008073/p23/abs4 -/
def darfGaenzlichVerhalten (krankOderWoechnerin : Bool) (gefahr : Wertung) : Wertung :=
  if !krankOderWoechnerin then .ja else Wertung.nicht gefahr

/-! ## Sätze -/

/-- Ohne Angehörige im Haushalt oder ohne Antrag gibt es nie eine Verlängerung. -/
theorem keine_verlaengerung (a o : Bool) (w : Wertung) (h : a = false ∨ o = false) : verlaengerungMoeglich a w o = .nein := by
  rcases h with h | h <;> subst h <;> simp [verlaengerungMoeglich]

/-- Die Höchstdauer der Verlängerung ist mindestens zwei und höchstens drei Monate. -/
theorem hoechstMonate_grenzen (w : Wertung) : 2 ≤ (hoechstMonate w).1 ∧ (hoechstMonate w).2 ≤ 3 := by
  cases w <;> decide

/-- Ohne unterhaltsberechtigte Erben gibt es kein Sterbeentgelt, gleich wie hoch das Monatsentgelt war (folgt direkt aus der Definition). -/
theorem sterbeEntgelt_ohne_erben (m : Nat) : sterbeEntgeltCent false m = 0 := rfl

/-! ## Beispiele an den Grenzen -/

/-- Tod am Montag, 9. März 2026: ohne eigenen Haushalt bis Montag, 23. März; mit eigenem bis Donnerstag, 9. April. -/
example : raeumungNachTod ⟨2026, 3, 9⟩ false = some (.am (Datum.toTag ⟨2026, 3, 23⟩)) := by decide +kernel
example : raeumungNachTod ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 4, 9⟩)) := by decide +kernel
/-- Vorzeitige Auflösung am Montag, 9. März 2026: drei Tage bis Donnerstag, 12. März; vierzehn bis Montag, 23. März. -/
example : raeumungNachAufloesung ⟨2026, 3, 9⟩ false = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) := by decide +kernel
example : raeumungNachAufloesung ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 3, 23⟩)) := by decide +kernel
/-- Auflösung am Mittwoch, 11. März 2026: der dritte Tag ist Samstag, die Frist rückt auf Montag, den 16. März. -/
example : raeumungNachAufloesung ⟨2026, 3, 11⟩ false = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) := by decide +kernel

/-- Tod am 31. Jänner 2027 (Sonntag): ein Monat endet am 28. Februar (Sonntag), verschoben 1. März. -/
example : raeumungNachTod ⟨2027, 1, 31⟩ true = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) := by decide +kernel
/-- Monatsende: die Verlängerung um zwei Monate vom Ende des ersten Monats reicht bis 28. April (bei Anschluss am verschobenen 1. März bis 3. Mai), drei Monate ab dem
    Todestag bis 30. April. Das Ergebnis ist offen. -/
theorem hoechstesEnde_monatsende :
    hoechstesEnde ⟨2027, 1, 31⟩ true 2 = some (.offen (Datum.toTag ⟨2027, 4, 28⟩) (Datum.toTag ⟨2027, 5, 3⟩)) := by decide +kernel
example : hoechstesEnde ⟨2026, 3, 9⟩ true 2 = some (.am (Datum.toTag ⟨2026, 6, 9⟩)) := by decide +kernel
example : hoechstesEnde ⟨2026, 3, 9⟩ false 2 = some (.am (Datum.toTag ⟨2026, 5, 26⟩)) := by decide +kernel
/-- Vierzehn Tage enden am Samstag, 21. 3. 2026: ob zwei Monate dort oder am Montag anschließen, ist offen. -/
example : hoechstesEnde ⟨2026, 3, 7⟩ false 2 = some (.offen (Datum.toTag ⟨2026, 5, 21⟩) (Datum.toTag ⟨2026, 5, 26⟩)) := by
  decide +kernel
example : hoechstesEnde ⟨2026, 3, 9⟩ true 4 = none := by decide
/- Drei Monate: in einem Zug gerechnet am 15. April, in zwei Schritten am 16. April. -/
example : hoechstesEnde ⟨2026, 1, 1⟩ false 3 = some (.offen (Datum.toTag ⟨2026, 4, 15⟩) (Datum.toTag ⟨2026, 4, 16⟩)) := by
  decide +kernel
example : raeumungNachTod ⟨1999, 12, 31⟩ true = none := by decide
example : raeumungNachAufloesung ⟨1999, 12, 31⟩ true = none := by decide
example : hoechstesEnde ⟨1999, 12, 31⟩ true 2 = none := by decide

example : verlaengerungMoeglich true .ja true = .offen := by decide
example : verlaengerungMoeglich true .offen true = .offen := by decide
example : verlaengerungMoeglich true .nein true = .nein := by decide
example : verlaengerungMoeglich false .ja true = .nein := keine_verlaengerung false true .ja (Or.inl rfl)
example : verlaengerungMoeglich true .ja false = .nein := keine_verlaengerung true false .ja (Or.inr rfl)
example : hoechstMonate .ja = (3, 3) := by decide
example : hoechstMonate .offen = (2, 3) := by decide
example : hoechstMonate .nein = (2, 2) := by decide
example : sterbeEntgeltCent true 300000 = 300000 := by decide
example : sterbeEntgeltCent false 300000 = 0 := sterbeEntgelt_ohne_erben 300000
example : darfGaenzlichVerhalten true .ja = .nein := by decide
example : darfGaenzlichVerhalten true .nein = .ja := by decide
example : darfGaenzlichVerhalten true .offen = .offen := by decide
example : darfGaenzlichVerhalten false .ja = .ja := by decide

end AustrianLawLean.GutsAG.Dienstwohnung
