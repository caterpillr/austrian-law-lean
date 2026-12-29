import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# Oö. Wasserversorgungsgesetz 2015: Ausnahmen von Anschluss- und Bezugspflicht (§ 5 Abs 5, § 6 Abs 2, § 7)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Wasserversorgungsgesetz 2015 (Gesetzesnummer 20000819), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 5 `LOO40016487`, § 6 `LOO40016488`, § 7 `LOO40016489` (seit 1. April 2015).

## Geltungsbeginn

Die Fassung gilt seit 1. April 2015. Eine Ausnahme nach § 6 Abs 2 oder § 7 Abs 1 setzt eine Anlage voraus, die bei Entstehen
der Anschlusspflicht schon bestand; Altfälle nach dem Oö. Wasserversorgungsgesetz 1997 sind nicht modelliert.

## Wortlaut

**§ 5 Abs 5 Satz 3 und 4 Oö. WVG 2015:** „In diesem Bescheid ist auf die Möglichkeit der Gewährung einer Ausnahme von der Anschlusspflicht nach den Bestimmungen des § 6 hinzuweisen. Ohne Anführung dieses Hinweises findet kein Ablauf der Frist zur Stellung des Antrags nach § 6 Abs. 2 statt.“

**§ 6 Abs 2 Z 1 Oö. WVG 2015:** „dies die Anschlussverpflichtete bzw. der Anschlussverpflichtete spätestens binnen vier Wochen nach Zustellung des Bescheids nach § 5 Abs. 5 beantragt“; Z 4: „die Kosten […] mindestens doppelt so hoch wären wie die durchschnittlichen Anschlusskosten in der Gemeinde.“

**§ 7 Abs 2 Oö. WVG 2015:** „Wird ein solcher Befund nicht innerhalb von fünf Jahren und sechs Monaten ab Rechtskraft der Ausnahmebewilligung vorgelegt, so erlischt die Ausnahmebewilligung.“

## Lesarten

* Vier Wochen (§ 6 Abs 2 Z 1) sind 28 Tage ab Zustellung. Fällt der 28. Tag auf einen Samstag, Sonntag oder Feiertag, endet
  die Frist nach § 33 Abs 2 AVG am nächsten Werktag (Anwendung des AVG, weil die Behörde nach dem AVG entscheidet). Das Modell
  kennt keinen Kalender: Tag 28 ist sicher rechtzeitig, Tag 29 bis 33 ist ungeklärt (längste Verschiebung über Feiertage und
  Wochenende, Annahme), ab Tag 34 verspätet. Eingabe ist der Tag, an dem der Antrag zur Post gegeben wird oder unmittelbar
  einlangt (§ 33 Abs 3 AVG: der Postlauf zählt nicht).
* § 6 Abs 2 gilt nur für Objekte, die beim Entstehen der Anschlusspflicht schon eine eigene Wasserversorgungsanlage hatten
  (Eingabe `bestandBeiEntstehen`).
* Ohne Hinweis im Bescheid läuft die Antragsfrist nach dem Wortlaut nicht ab (§ 5 Abs 5 letzter Satz): Das Modell gibt dann
  „rechtzeitig“ ohne Fristende.
* „Mindestens doppelt so hoch“ ist eine Untergrenze (Kosten ≥ 2 × Durchschnitt); die Kostenseite ist in Cent eingegeben.
* „Nicht älter als sechs Monate“ wird in vollen Monaten gerechnet. Bei genau sechs vollen Monaten ist die Zählweise offen.
* § 7 Abs 2: Der neue Befund ist „nach Ablauf von fünf Jahren“ vorzulegen, spätestens innerhalb von fünf Jahren und sechs
  Monaten. Eine Vorlage im 60. bis 65. vollen Monat wahrt die Ausnahme; eine spätere nicht; bei 66 vollen Monaten ist es offen.
  Ob eine frühere Vorlage genügt, sagt der Text nicht: offen. Ob der Befund nicht älter als sechs Monate war, gehört zur Eingabe.
* § 7 Abs 1: Die Ausnahme ist „mit zehn Jahren befristet“: nach mehr als 120 vollen Monaten gilt sie jedenfalls nicht mehr, bei
  120 ist es offen, außer die Ausnahme ist schon nach Abs 2 erloschen. Ab wann die zehn Jahre laufen, sagt § 7 Abs 1
  nicht; das Modell zählt ab Rechtskraft (Lesart).

## Rechtsprechung

Abfrage wie in `OoeWVG/Anschluss.lean`. Zu § 6 Abs 2 Z 4:

* VwGH Ra 2019/07/0119, 24. Februar 2020, ECLI:AT:VWGH:2020:RA2019070119.L03: »Derartige Anhaltspunkte hat die antragstellende Partei im Verfahren auf Erteilung einer Ausnahme von der Anschlusspflicht begründet darzulegen« (ebenso Ra 2019/07/0018, 12. Mai 2021). Das ist eine Darlegungslast im Verfahren; das Modell rechnet mit den festgestellten Kosten und bildet das Vorbringen nicht ab.

Zu § 7 (Erlöschen) und zur Antragsfrist ist unter den gelesenen Rechtssätzen keiner.

## Befunde

* `antragsfrist_grenze`: Der 28. Tag nach Zustellung ist rechtzeitig, der 29. bis 33. Tag sind ungeklärt, ab dem 34. Tag ist
  der Antrag verspätet.
* `ohne_hinweis_keine_frist`: Ohne den Hinweis aus § 5 Abs 5 läuft die Antragsfrist nicht, auch nach mehr als vier Wochen.
* `kosten_zu_niedrig_scheitert`: Unter dem Doppelten der durchschnittlichen Anschlusskosten scheitert die Ausnahme, auch
  wenn die übrigen Voraussetzungen erfüllt sind.
* `erloeschen_grenze`: Ein im 60. bis 65. vollen Monat vorgelegter Befund hält die Ausnahme aufrecht; wird er erst im 67.
  oder gar nicht vorgelegt, erlischt sie; bei 66 Monaten und bei Vorlage vor Ablauf der fünf Jahre ist es offen.
* `befristung_zehn_jahre`: Nach mehr als zehn Jahren gilt die Ausnahme auch mit rechtzeitigem Befund nicht mehr.

## Nicht modelliert

* § 6 Abs 2 Z 2 und 3 (Befund der Trinkwasserverordnung, Menge): Eingaben; die Befundgültigkeit von sechs Monaten ist
  über die Monatszahl modelliert, nicht über den Befundinhalt.
* § 6 Abs 3 (Nutzwasser-Ausnahme) und § 6 Abs 4 (Bekanntgabe des Wegfalls, Widerruf): nicht modelliert.
* § 7 Abs 1 (auf zehn Jahre befristete Ausnahme von der Bezugspflicht): die vier Voraussetzungen (Bestand der eigenen Anlage,
  Befund, Menge, keine Verbindung und keine hygienische Gefährdung) sind nicht modelliert; nur Befristung und Erlöschen
  (`erloeschen`).
* § 8 (fremde Grundstücke, Entschädigung): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5 Abs 5, 6 Abs 2, 7 Oö. WVG 2015 | `antragsfrist_grenze`, `erloeschen_grenze`

namespace AustrianLawLean.OoeWVG.Ausnahmen

/-- Kleene-Und: `some false` gewinnt, `some true` nur bei beiden Seiten `some true`, sonst ungeklärt. -/
def und3 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- § 6 Abs 2 Z 1: Antrag binnen vier Wochen (28 Tage) nach Zustellung; Tag 29 bis 33 ungeklärt (Verschiebung des
    Fristendes), ab Tag 34 verspätet. Ohne Hinweis (§ 5 Abs 5) läuft keine Frist. -/
def antragRechtzeitig (hinweis : Bool) (tageNachZustellung : Nat) : Option Bool :=
  if !hinweis then some true
  else if tageNachZustellung ≤ 28 then some true
  else if tageNachZustellung ≤ 33 then none
  else some false

/-- § 6 Abs 2 Z 4: Kosten (Cent) mindestens doppelt so hoch wie der Durchschnitt (Cent). Die Kosten umfassen nach dem Wortlaut
    Anschlussleitung und alle Einrichtungen, die Wiederherstellung beeinträchtigter Anlagen und Entschädigungen nach § 8 Abs 1. -/
def kostenDoppelt (kostenCent durchschnittCent : Nat) : Bool :=
  decide (2 * durchschnittCent ≤ kostenCent)

/-- § 6 Abs 2 Z 2: Befund nicht älter als sechs Monate; volle Monate: bis 5 ja, 6 ungeklärt, ab 7 nein. -/
def befundAktuell (vollMonate : Nat) : Option Bool :=
  if vollMonate ≤ 5 then some true
  else if vollMonate = 6 then none
  else some false

/-- § 7: Ist die Bezugsausnahme weg (erloschen nach Abs 2 oder nach Abs 1 abgelaufen)? `vorlageMonat` ist die Zahl voller
    Monate seit Rechtskraft, nach der ein tauglicher Befund vorgelegt wurde (`none`: keiner). `false`: sie besteht; `true`:
    nicht mehr; `none`: offen. -/
def erloeschen (vollMonateSeitRechtskraft : Nat) (vorlageMonat : Option Nat) : Option Bool :=
  if 120 < vollMonateSeitRechtskraft then some true
  else
    let nachAbs2 : Option Bool :=
      if vollMonateSeitRechtskraft ≤ 65 then some false
      else match vorlageMonat with
        | some v =>
          if v < 60 then none
          else if v ≤ 65 then some false
          else if v = 66 then none
          else some true
        | none => if vollMonateSeitRechtskraft = 66 then none else some true
    -- bei genau 120 Monaten ist nur die Befristung offen; ein Erlöschen nach Abs 2 steht fest
    if vollMonateSeitRechtskraft = 120 ∧ nachAbs2 ≠ some true then none else nachAbs2

/-- § 6 Abs 2 Z 1 bis 4 (kumulativ) für die Ausnahme von der Anschlusspflicht, nur für Objekte mit eigener Anlage beim
    Entstehen der Anschlusspflicht. -/
def ausnahmeAnschluss (bestandBeiEntstehen antrag befund wasser : Option Bool) (kosten : Bool) : Option Bool :=
  und3 bestandBeiEntstehen (und3 (und3 antrag befund) (und3 wasser (some kosten)))

example : antragRechtzeitig true 28 = some true := by decide
example : antragRechtzeitig true 29 = none := by decide
example : antragRechtzeitig true 34 = some false := by decide
example : antragRechtzeitig false 400 = some true := by decide

theorem antragsfrist_grenze : antragRechtzeitig true 28 = some true ∧ antragRechtzeitig true 29 = none ∧
    antragRechtzeitig true 33 = none ∧ antragRechtzeitig true 34 = some false := by
  decide

theorem ohne_hinweis_keine_frist : antragRechtzeitig false 1000 = some true := by
  decide

theorem kosten_grenze : kostenDoppelt 19999 10000 = false ∧ kostenDoppelt 20000 10000 = true := by
  decide

theorem erloeschen_grenze : erloeschen 65 none = some false ∧ erloeschen 66 none = none ∧
    erloeschen 67 none = some true ∧ erloeschen 80 (some 59) = none ∧ erloeschen 80 (some 60) = some false ∧
    erloeschen 80 (some 65) = some false ∧ erloeschen 80 (some 66) = none ∧ erloeschen 80 (some 67) = some true := by
  decide

theorem befristung_zehn_jahre (m : Nat) (v : Option Nat) (h : 120 < m) : erloeschen m v = some true := by
  simp [erloeschen, h]

/-- Am Übergang: bei 120 Monaten ist die Befristung offen, ein schon eingetretenes Erlöschen nach Abs 2 bleibt. -/
example : erloeschen 119 (some 62) = some false ∧ erloeschen 120 (some 62) = none ∧
    erloeschen 121 (some 62) = some true ∧ erloeschen 120 none = some true ∧ erloeschen 120 (some 70) = some true := by
  decide

/-- Eine zu niedrige Kostenlage scheitert, auch wenn die übrigen Voraussetzungen erfüllt sind. -/
theorem kosten_zu_niedrig_scheitert :
    ausnahmeAnschluss (some true) (some true) (some true) (some true) false = some false := by
  decide

/-- Ohne eigene Anlage beim Entstehen der Anschlusspflicht gibt es keine Ausnahme. -/
theorem ohne_eigene_anlage_keine_ausnahme :
    ausnahmeAnschluss (some false) (some true) (some true) (some true) true = some false := by
  decide

example : befundAktuell 5 = some true ∧ befundAktuell 6 = none ∧ befundAktuell 7 = some false := by decide

/-- Beginn der Fassung (1. April 2015). -/
def fassungAb : Datum := ⟨2015, 4, 1⟩

/-- Ausnahme von der Anschlusspflicht für einen Stichtag; vor dem 1. April 2015 ungeklärt (`none`). -/
def ausnahmeAnschlussAm (stichtag : Datum) (bestand antrag befund wasser : Option Bool) (kosten : Bool) : Option Bool :=
  if Datum.le fassungAb stichtag then ausnahmeAnschluss bestand antrag befund wasser kosten else none

example : ausnahmeAnschlussAm ⟨2015, 3, 31⟩ (some true) (some true) (some true) (some true) true = none := by decide
example : ausnahmeAnschlussAm ⟨2026, 12, 29⟩ (some true) (some true) (some true) (some true) true = some true := by decide

end AustrianLawLean.OoeWVG.Ausnahmen
