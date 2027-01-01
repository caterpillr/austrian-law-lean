import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Katastrophenhilfe- und Krisenmanagementgesetz: Inanspruchnahme von Unterkünften und Löschung der Einsatzdaten (§§ 20, 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000075). Dokumentnummern: § 20
`LWI40001626` (seit 1. Jänner 2014), § 24 `LWI40017451` (seit 17. April 2025); zur Löschfrist auch die Fassungen `LWI40012920`
(1. Dezember 2018 bis 16. April 2025) und `LWI40001630` (1. Jänner 2014 bis 30. November 2018).

Zitate (wörtlich, gekürzt mit […]):
* **§ 20 Abs 1** (`LWI40001626`): „Die Behörde kann, wenn im Zuge oder als unmittelbare Folge eines Ereignisses gemäß § 2
  Abs. 1 bis 3 Betroffene nicht anders untergebracht und versorgt werden können, geeignete Baulichkeiten und Liegenschaften samt
  Einrichtungen bzw. Teile hievon zur vorübergehenden Unterbringung und Versorgung im unbedingt notwendigen Umfang mit Bescheid in
  Anspruch nehmen.“
* **§ 20 Abs 2** (`LWI40001626`): „Dieser ist sechs Wochen aufrecht zu erhalten.“
* **§ 20 Abs 4** (`LWI40001626`): „Die Inanspruchnahme nach Abs. 3 erlischt spätestens mit der Beendigung der Einsatzmaßnahmen,
  jene nach Abs. 1 spätestens mit Ablauf von sechs Monaten nach Beendigung der Einsatzmaßnahmen.“
* **§ 24 Abs 6** (`LWI40017451`): „… sind von der Behörde und allen Übermittlungsempfängern Daten gemäß Abs. 1 spätestens zehn
  Jahre ab Ereignisbeginn zu löschen; Übermittlungsempfänger trifft diese Verpflichtung bei Daten gemäß Abs. 1 lit. a jedoch
  schon drei Jahre ab Ereignisbeginn.“
* **§ 24 Abs 6, frühere Fassung** (`LWI40001630`): „… spätestens 30 Jahre ab Ereignisbeginn zu löschen …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS bei VwGH, Landesverwaltungsgerichten, VfGH und Justiz nach dem Titel des Gesetzes und nach
der Normbezeichnung ‚W-KKG‘: kein Treffer (bei VwGH, VfGH und Justiz nur in den Rechtssätzen gesucht). Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Zwei Arten der Inanspruchnahme enden verschieden (`besteht`)**: mit Bescheid spätestens sechs Monate nach Ende der
  Einsatzmaßnahmen, ohne Verfahren (Gefahr im Verzug) schon mit deren Ende. `ja` heißt nur, dass die Höchstdauer nicht
  überschritten ist.
* **Die Löschfrist wurde 2018 von 30 auf zehn Jahre verkürzt (`loeschfristJahre`)**: Übergangsrecht dazu nennt das Gesetz nicht.
  Lesart: Für Daten, die noch gespeichert sind, gilt die Frist der Fassung, die am Prüftag gilt.
* **Für Empfänger der Daten von Betroffenen nur drei Jahre**: Die Behörde selbst hat auch für diese Daten die längere Frist.

## Lesarten

* Das Ende der sechs Monate ist ein bloßer Zeitablauf, er rückt an freien Tagen nicht. Am letzten Tag der Einsatzmaßnahmen ist
  die Inanspruchnahme ohne Bescheid `offen`.
* Sechs Wochen Anschlag: Zählt man den Tag des Anschlags mit, ist der 43. Tag frei; nach der Wochenrechnung (§ 32 Abs 2 AVG)
  läuft die Frist erst mit diesem Tag ab. Am 43. Tag ist das Abnehmen daher `offen`. Fällt dieser Tag auf einen freien Tag, kann
  die Frist auf den folgenden Werktag rücken (§ 33 Abs 2 AVG): bis dahin `offen`. Danach ist das Abnehmen zulässig.
* Fällt das Ende der Löschfrist auf einen freien Tag, ist bis zum folgenden Werktag `offen`, ob die Löschung schon überfällig ist.
* ‚Insoweit andere gesetzliche Verpflichtungen dem nicht entgegenstehen‘ wird als eine Wertung für den ganzen Datensatz
  geführt.

## Geltungsbeginn

§ 20 seit 1. Jänner 2014 (erste Fassung im RIS), § 24 Abs 6 in den drei genannten Fassungen ab demselben Tag. Davor `offen`
bzw. `none`.

## Nicht modelliert

* § 20 Abs 1 Satz 3 (Zumutbarkeit der Beschränkung) fließt nur als Eingabe ein; § 20 hat keine weiteren Absätze als 1 bis 4.
* § 20 Abs 2 (Anbringen einer Ausfertigung im Bereich der Baulichkeit).
* § 22 Entschädigung: siehe `WrKHG.Entschaedigung`. § 25 Abs 1 Z 11 (Strafe, wenn die Räume nicht zur Verfügung gestellt
  werden): siehe `WrKHG.Strafen`.
* § 24 Abs 1 bis 5 (welche Daten verarbeitet und übermittelt werden dürfen).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20000075/p24@LWI40017451/abs1-5: Ermächtigung zur Verarbeitung und Übermittlung, keine Frist
-/

-- Modultabelle: §§ 20, 24 Wiener Katastrophenhilfe- und Krisenmanagementgesetz | `zulaessig`, `besteht`, `loeschungUeberfaellig`

namespace AustrianLawLean.WrKHG.Unterkunft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Seit diesem Tag gilt die gelesene Fassung des § 20 und die älteste gelesene des § 24. -/
def stichtag : Datum := ⟨2014, 1, 1⟩

/-- Seit diesem Tag gilt die Zehnjahresfrist. -/
def stichtagZehn : Datum := ⟨2018, 12, 1⟩

/-- Darf die Behörde die Unterkunft in Anspruch nehmen? `keineAndereMoeglichkeit`: Betroffene können nicht anders untergebracht
werden bzw. es stehen den Einsatzkräften keine geeigneten Liegenschaften der Gemeinde zur Verfügung; `geeignet`, `notwendig`
(unbedingt notwendiger Umfang) und `zumutbar` (Beschränkung der Nutzung) sind Wertungen. `mitBescheid` (§ 20 Abs 1) oder
`gefahrImVerzug` (Abs 3) ist die Form. `ja` heißt nur, dass § 20 nicht entgegensteht.

@key 20000075/p20@LWI40001626/abs1
@key 20000075/p20@LWI40001626/abs3 -/
def zulaessig (tag : Datum) (ereignis : Bool) (keineAndereMoeglichkeit geeignet notwendig zumutbar : Wertung)
    (mitBescheid : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  if Datum.lt tag stichtag then .offen
  else if !ereignis then .nein
  else
    let form : Wertung := if mitBescheid then .ja else gefahrImVerzug
    keineAndereMoeglichkeit.und (geeignet.und (notwendig.und (zumutbar.und form)))

/-- Die Form der Inanspruchnahme für ihre Dauer. -/
inductive Art where
  | mitBescheid
  | gefahrImVerzug

/-- Ist die Höchstdauer am Tag `tag` noch nicht überschritten? `beendigung` ist der Tag, an dem die Einsatzmaßnahmen beendet
wurden (`none`: noch nicht). Vor dem Geltungsbeginn `offen`.

@key 20000075/p20@LWI40001626/abs4 -/
def besteht (art : Art) (beendigung : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag stichtag then .offen
  else match beendigung with
  | none => .ja
  | some b => match art with
    | .mitBescheid => if Datum.le tag (b.plusMonate 6) then .ja else .nein
    | .gefahrImVerzug => if Datum.lt tag b then .ja else if tag == b then .offen else .nein

/-- § 20 Abs 2 Satz 2: Darf der Anschlag des Bescheides am Tag `heute` abgenommen werden (angebracht am Tag `anschlag`)?

@key 20000075/p20@LWI40001626/abs2 -/
def anschlagAbnehmbar (anschlag heute : Datum) : Wertung :=
  if Datum.lt anschlag stichtag then .offen
  else if Datum.lt heute (anschlag.plusTage 42) then .nein
  else if Datum.le heute (GrundverkehrFrist.spaetestesEnde (anschlag.plusTage 42)) then .offen else .ja

/-- Welche Daten: die der Betroffenen und Angehörigen (lit a) oder andere (lit b bis d). -/
inductive Daten where
  | betroffene
  | andere

/-- Wer speichert: die Behörde oder ein Übermittlungsempfänger. -/
inductive Stelle where
  | behoerde
  | empfaenger

/-- Die Höchstfrist in Jahren ab Ereignisbeginn, nach der am Tag `heute` geltenden Fassung; `none` vor dem Geltungsbeginn. -/
def loeschfristJahre (heute : Datum) (d : Daten) (s : Stelle) : Option Nat :=
  if Datum.lt heute stichtag then none
  else match s, d with
  | .empfaenger, .betroffene => some 3
  | _, _ => some (if Datum.lt heute stichtagZehn then 30 else 10)

/-- Ist die Löschung am Tag `heute` überfällig (Ereignisbeginn `beginn`)? `andereVerpflichtung`: Eine andere gesetzliche
Aufbewahrungspflicht steht der Löschung entgegen.

@key 20000075/p24@LWI40017451/abs6 -/
def loeschungUeberfaellig (beginn heute : Datum) (d : Daten) (s : Stelle) (andereVerpflichtung : Wertung) : Wertung :=
  match loeschfristJahre heute d s with
  | none => .offen
  | some n =>
    if Datum.lt heute beginn then .offen
    else
      let ende := beginn.plusJahre n
      let faellig : Wertung :=
        if Datum.le heute ende then .nein
        else if Datum.le heute (GrundverkehrFrist.spaetestesEnde ende) then .offen else .ja
      faellig.und andereVerpflichtung.nicht

/-! ## Sätze und Beispiele -/

/-- Ohne Bescheid und ohne Gefahr im Verzug ist die Inanspruchnahme nicht gedeckt. -/
theorem zulaessig_ohne_form (t : Datum) (a g n z : Wertung) (h : Datum.lt t stichtag = false) :
    zulaessig t true a g n z false .nein = .nein := by
  unfold zulaessig
  cases a <;> cases g <;> cases n <;> cases z <;> simp [h, Wertung.und]

/-- Beispiel zum Ende der Einsatzmaßnahmen am 1. März 2027: ohne Bescheid endet die Inanspruchnahme mit diesem Tag, mit Bescheid
sechs Monate später. -/
theorem besteht_beispiel :
    besteht .gefahrImVerzug (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .ja ∧
    besteht .gefahrImVerzug (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .offen ∧
    besteht .gefahrImVerzug (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = .nein ∧
    besteht .mitBescheid (some ⟨2027, 3, 1⟩) ⟨2027, 9, 1⟩ = .ja ∧
    besteht .mitBescheid (some ⟨2027, 3, 1⟩) ⟨2027, 9, 2⟩ = .nein := by
  decide +kernel

/-- Für Empfänger sind die Daten der Betroffenen nach drei Jahren zu löschen, für die Behörde nach zehn. -/
theorem loeschfrist_vergleich :
    loeschfristJahre ⟨2027, 1, 1⟩ .betroffene .empfaenger = some 3 ∧
    loeschfristJahre ⟨2027, 1, 1⟩ .betroffene .behoerde = some 10 ∧
    loeschfristJahre ⟨2018, 11, 30⟩ .andere .behoerde = some 30 ∧
    loeschfristJahre ⟨2018, 12, 1⟩ .andere .behoerde = some 10 := by
  decide

example : zulaessig ⟨2027, 1, 1⟩ true .ja .ja .ja .ja true .nein = .ja := by decide

example : zulaessig ⟨2027, 1, 1⟩ false .ja .ja .ja .ja true .ja = .nein := by decide

example : zulaessig ⟨2027, 1, 1⟩ true .ja .ja .offen .ja false .ja = .offen := by decide

example : zulaessig ⟨2027, 1, 1⟩ true .ja .ja .ja .ja false .nein = .nein :=
  zulaessig_ohne_form ⟨2027, 1, 1⟩ .ja .ja .ja .ja (by decide)

example : besteht .mitBescheid none ⟨2030, 1, 1⟩ = .ja := by decide +kernel

-- Monatsende: sechs Monate nach dem 31. August 2027 ist der 29. Februar 2028.
example : besteht .mitBescheid (some ⟨2027, 8, 31⟩) ⟨2028, 2, 29⟩ = .ja := by decide +kernel

example : besteht .mitBescheid (some ⟨2027, 8, 31⟩) ⟨2028, 3, 1⟩ = .nein := by decide +kernel

example : anschlagAbnehmbar ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ = .nein := by decide +kernel

example : anschlagAbnehmbar ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = .offen := by decide +kernel

example : anschlagAbnehmbar ⟨2027, 1, 1⟩ ⟨2027, 2, 13⟩ = .ja := by decide +kernel

-- Anschlag Samstag 2. Jänner 2027: Der 43. Tag ist Samstag, der 13. Februar; bis Montag, 15. Februar, offen.
example : anschlagAbnehmbar ⟨2027, 1, 2⟩ ⟨2027, 2, 15⟩ = .offen := by decide +kernel

example : anschlagAbnehmbar ⟨2027, 1, 2⟩ ⟨2027, 2, 16⟩ = .ja := by decide +kernel

-- Ereignisbeginn 1. März 2027: Empfänger von Daten der Betroffenen bis 1. März 2030 (Freitag).
example : loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .betroffene .empfaenger .nein = .nein := by decide +kernel

example : loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .betroffene .empfaenger .nein = .ja := by decide +kernel

-- Ende am Samstag 2. März 2030: bis Montag offen, Dienstag überfällig.
example : loeschungUeberfaellig ⟨2027, 3, 2⟩ ⟨2030, 3, 4⟩ .betroffene .empfaenger .nein = .offen := by decide +kernel

example : loeschungUeberfaellig ⟨2027, 3, 2⟩ ⟨2030, 3, 5⟩ .betroffene .empfaenger .nein = .ja := by decide +kernel

example : loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ .betroffene .behoerde .nein = .nein := by decide +kernel

example : loeschungUeberfaellig ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ .betroffene .empfaenger .ja = .nein := by decide +kernel

end AustrianLawLean.WrKHG.Unterkunft
