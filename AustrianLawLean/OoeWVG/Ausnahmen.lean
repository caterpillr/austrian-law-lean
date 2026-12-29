import AustrianLawLean.Grundlagen.GrundverkehrFrist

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

* Vier Wochen (§ 6 Abs 2 Z 1) sind 28 Tage ab Zustellung. Fällt der 28. Tag auf einen Samstag, Sonntag oder Feiertag, rückt
  das Ende auf den nächsten Werktag: nach § 33 Abs 2 AVG (Verfahrensfrist) und nach Art 5 EuFrÜb (materiellrechtliche Frist,
  VwGH 95/18/0786) gleich; am 24. Dezember und am Karfreitag, wo die Regeln auseinandergehen, ist es ungeklärt. Berührt die
  Frist die Zeit vom 22. März bis 30. April 2020, ist bis zum so verlängerten Ende ungeklärt (COVID-19-VwBG § 2).
* Eingabe ist der Tag, an dem der Antrag bei der Behörde einlangt, und gegebenenfalls der Tag der Postaufgabe. Ob der Postlauf
  nicht zählt (§ 33 Abs 3 AVG), hängt davon ab, ob die Frist verfahrensrechtlich ist; das ist nicht entschieden: Wer nur mit der
  Postaufgabe rechtzeitig wäre, bekommt ein ungeklärtes Ergebnis.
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

* `antragsfrist_grenze_ooeAusnahme`: Zustellung am 1. Juni 2027: am 29. Juni ist der Antrag rechtzeitig, am 30. Juni verspätet; zählt
  nur die Postaufgabe als rechtzeitig, ist es ungeklärt.
* `ohne_hinweis_keine_frist`: Ohne den Hinweis aus § 5 Abs 5 läuft die Antragsfrist nicht, auch nach mehr als vier Wochen.
* `kosten_zu_niedrig_scheitert`: Unter dem Doppelten der durchschnittlichen Anschlusskosten scheitert die Ausnahme, auch
  wenn die übrigen Voraussetzungen erfüllt sind.
* `erloeschen_grenze_ooeAusnahme`: Ein im 60. bis 65. vollen Monat vorgelegter Befund hält die Ausnahme aufrecht; wird er erst im 67.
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
-- Modultabelle: §§ 5 Abs 5, 6 Abs 2, 7 Oö. WVG 2015 | `antragsfrist_grenze_ooeAusnahme`, `erloeschen_grenze_ooeAusnahme`

namespace AustrianLawLean.OoeWVG.Ausnahmen

/-- Kleene-Und: `some false` gewinnt, `some true` nur bei beiden Seiten `some true`, sonst ungeklärt. -/
def und3 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- § 6 Abs 2 Z 1: Antrag binnen vier Wochen nach Zustellung des Bescheids. `einlangen` ist der Tag, an dem der Antrag bei der
    Behörde einlangt, `postaufgabe` der Tag der Aufgabe, falls er mit der Post kam. Ohne Hinweis (§ 5 Abs 5) läuft keine Frist.
    `some true`: rechtzeitig, `some false`: verspätet, `none`: ungeklärt. -/
def antragRechtzeitig (hinweis : Bool) (zustellung : Datum) (postaufgabe : Option Datum) (einlangen : Datum) : Option Bool :=
  if !hinweis then some true
  else
    let frist := fun tag => AustrianLawLean.Grundlagen.GrundverkehrFrist.antragsfrist zustellung (zustellung.plusTage 28) tag
    match frist einlangen with
    | .ja => some true
    | .offen => none
    | .nein => match postaufgabe with
      | some p => if frist p = .nein then some false else none
      | none => some false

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

/-- Zustellung am 1. Juni 2027: die vier Wochen enden am Dienstag, 29. Juni. -/
theorem antragsfrist_grenze_ooeAusnahme :
    antragRechtzeitig true ⟨2027, 6, 1⟩ none ⟨2027, 6, 29⟩ = some true ∧
    antragRechtzeitig true ⟨2027, 6, 1⟩ none ⟨2027, 6, 30⟩ = some false ∧
    antragRechtzeitig true ⟨2027, 6, 1⟩ (some ⟨2027, 6, 29⟩) ⟨2027, 7, 1⟩ = none ∧
    antragRechtzeitig true ⟨2027, 6, 1⟩ (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = some false := by
  decide +kernel

/-- Endet die Frist an einem Samstag (Zustellung am 8. Mai 2027, Ende 5. Juni), genügt der Montag; bei einer Frist, die das
    Frühjahr 2020 berührt, ist das Ergebnis ungeklärt. -/
example : antragRechtzeitig true ⟨2027, 5, 8⟩ none ⟨2027, 6, 7⟩ = some true ∧
    antragRechtzeitig true ⟨2027, 5, 8⟩ none ⟨2027, 6, 8⟩ = some false ∧
    antragRechtzeitig true ⟨2020, 3, 2⟩ none ⟨2020, 4, 15⟩ = none := by
  decide +kernel

theorem ohne_hinweis_keine_frist :
    antragRechtzeitig false ⟨2027, 1, 1⟩ none ⟨2029, 1, 1⟩ = some true := by
  decide +kernel

theorem kosten_grenze_ooeAusnahme : kostenDoppelt 19999 10000 = false ∧ kostenDoppelt 20000 10000 = true := by
  decide

theorem erloeschen_grenze_ooeAusnahme : erloeschen 65 none = some false ∧ erloeschen 66 none = none ∧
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
