import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeSHAG.Verfahren

/-!
# Niederösterreich: Kostentragung der Sozialhilfe durch Land und Gemeinden (§§ 43 und 44 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 43 (`LNO40042724`), § 44 (`LNO40042725`), beide ab 1. Jänner 2020.

Zitate (wörtlich, Auszüge):
* **§ 43 Abs 1** (`LNO40042724`): „Die Kosten der Sozialhilfe hat zunächst das Land zu tragen.“
* **§ 44 Abs 1** (`LNO40042725`): „50 % des Aufwandes an Leistungen der Sozialhilfe zur Sicherung des Lebensunterhalts und des Wohnbedarfs (§§ 13 und 14) nach dem 3. Abschnitt zu entrichten.“
* **§ 44 Abs 1** (`LNO40042725`): „Durch Aufenthalt in einer stationären Einrichtung wird jedoch eine derartige Kostenbeitragspflicht nicht begründet.“
* **§ 44 Abs 2** (`LNO40042725`): „Der Antrag auf Erlassung eines Kostenbescheides ist binnen sechs Monaten nach Bekanntgabe der Verpflichtung zur Kostentragung zu stellen.“
* **§ 44 Abs 4** (`LNO40042725`): „Der Leistungsanteil der Gemeinden (Beitrag) für die Kosten der Sozialhilfe beträgt 50 %.“

## Geltungsbeginn

Beide Paragraphen gelten seit dem 1. Jänner 2020 (§ 51 Abs 1); die Funktionen mit einem Datum geben für frühere Tage `none`,
`abrechnen` hat keines. Vom 22. März bis 30. April 2020 waren Fristen unterbrochen;
eine Antragsfrist, die diese Zeit berührt, rechnet das Modul nicht.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §44" --gericht Vwgh`: 0 Rechtssätze.

## Annahmen

* Cent-Beträge; eine Hälfte kann einen halben Cent ergeben (`Rat`), gerundet wird nicht (das Gesetz sagt nichts).
* Die Sechsmonatsfrist des Abs 2: offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb den Rahmen gibt.

## Nicht modelliert

* @nicht-modelliert 20001239/p43/abs1: Grundsatz, dass das Land die Kosten zunächst trägt; ohne eigene Rechnung.
* @nicht-modelliert 20001239/p43/abs2: Begriff der Kosten; `kosten` ist Eingabe.
* Die Aufteilung des Beitrags auf die Gemeinden nach der Finanzkraft (§ 44 Abs 4): ob anteilig, sagt der Text nicht; die
  Ermittlung der Finanzkraft.
* Die Kostenbeitragspflicht für Menschen mit besonderen Bedürfnissen geht als Tatsache ein (§ 26 NÖ SHG ist ein anderes Gesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 und 44 NÖ SAG | `jahresbeitrag_beispiele`, `kostenbescheid_beispiele`

namespace AustrianLawLean.NOeSHAG.Kostentragung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def gilt (t : Datum) : Bool := Datum.le ⟨2020, 1, 1⟩ t

/-- Der Einzelfall einer Leistung für Lebensunterhalt oder Wohnbedarf (§§ 13 und 14). `ausgenommenePerson`: Person nach § 5 Abs 2
    Z 2 bis 4. `behindertenmassnahme`: Mensch mit besonderen Bedürfnissen mit Maßnahme nach § 26 NÖ SHG. `nurStationaer`: Der
    Hauptwohnsitz in der Gemeinde beruht allein auf dem Aufenthalt in einer stationären Einrichtung. -/
structure Fall where
  ausgenommenePerson : Bool
  behindertenmassnahme : Bool
  nurStationaer : Bool
  deriving DecidableEq, Repr

/-- § 44 Abs 1: Beitrag der Hauptwohnsitzgemeinde zum Aufwand (Cent): die Hälfte, außer bei den ausgenommenen Personen und wo
    nur der stationäre Aufenthalt die Gemeinde verbindet (*Lesart* des zweiten Satzes: er schließt die Pflicht dieser Gemeinde
    aus; die Gegenlesart, nach der er nur die Gemeinde des Heims entlastet und eine frühere Wohnsitzgemeinde weiter zahlt, ist
    durch `nurStationaer` nicht erfasst). `none` vor 2020.
    @key 20001239/p44/abs1 -/
def beitragHauptwohnsitzgemeinde (stichtag : Datum) (f : Fall) (aufwandCent : Nat) : Option Rat :=
  if !gilt stichtag then none
  else if f.ausgenommenePerson || f.behindertenmassnahme || f.nurStationaer then some 0
  else some ((aufwandCent : Rat) / 2)

/-- Ein bloßer stationärer Aufenthalt begründet keinen Beitrag (ausgewiesen: folgt aus der Definition). -/
theorem stationaer_kein_beitrag (tag : Datum) (f : Fall) (c : Nat) (h : gilt tag = true) (hs : f.nurStationaer = true) :
    beitragHauptwohnsitzgemeinde tag f c = some 0 := by
  simp [beitragHauptwohnsitzgemeinde, h, hs]

theorem beitrag_beispiele_noesag :
    beitragHauptwohnsitzgemeinde ⟨2026, 1, 1⟩ ⟨false, false, false⟩ 100001 = some (100001 / 2) ∧
      beitragHauptwohnsitzgemeinde ⟨2026, 1, 1⟩ ⟨true, false, false⟩ 100000 = some 0 ∧
      beitragHauptwohnsitzgemeinde ⟨2026, 1, 1⟩ ⟨false, true, false⟩ 100000 = some 0 ∧
      beitragHauptwohnsitzgemeinde ⟨2026, 1, 1⟩ ⟨false, false, true⟩ 100000 = some 0 ∧
      beitragHauptwohnsitzgemeinde ⟨2019, 1, 1⟩ ⟨false, false, false⟩ 100000 = none := by decide +kernel

/-- § 44 Abs 3 und 4: Der jährliche Beitrag der Gemeinden an das Land neben den Beiträgen nach Abs 1: die Hälfte der nicht durch
    Kostenbeitrags- und Ersatzleistungen und Zuschüsse gedeckten Kosten (`deckung`, ohne die Gemeindebeiträge nach Abs 1),
    abzüglich der Beiträge nach Abs 1 (`beitraegeAbs1`). Übersteigen diese die Hälfte, sagt
    das Gesetz nichts (`none`), ebenso vor 2020.
    @key 20001239/p44/abs3
    @key 20001239/p44/abs4 -/
def jahresbeitrag (jahresbeginn : Datum) (kosten deckung beitraegeAbs1 : Nat) : Option Rat :=
  let anteil : Rat := ((kosten - deckung : Nat) : Rat) / 2
  if !gilt jahresbeginn || anteil < (beitraegeAbs1 : Rat) then none else some (anteil - beitraegeAbs1)

/-- Zusammen mit den Beiträgen nach Abs 1 zahlen die Gemeinden die Hälfte der ungedeckten Kosten (ausgewiesen: folgt aus der
    Definition). -/
theorem gemeinden_zahlen_haelfte (t : Datum) (k d b : Nat) (x : Rat) (h : jahresbeitrag t k d b = some x) :
    x + b = ((k - d : Nat) : Rat) / 2 := by
  simp only [jahresbeitrag] at h
  split at h
  · contradiction
  · injection h with h
    subst h
    exact Rat.sub_add_cancel

theorem jahresbeitrag_beispiele :
    jahresbeitrag ⟨2026, 1, 1⟩ 1000000 200000 300000 = some 100000 ∧
      jahresbeitrag ⟨2026, 1, 1⟩ 1000000 200000 400000 = some 0 ∧
      jahresbeitrag ⟨2026, 1, 1⟩ 1000000 200000 400001 = none ∧
      jahresbeitrag ⟨2019, 1, 1⟩ 1000000 0 0 = none := by decide +kernel

/-- § 44 Abs 5: Ergebnis der endgültigen Abrechnung gegen die monatlichen Vorschüsse. -/
inductive Abrechnung where
  /-- Fehlbetrag, im Weg der Ertragsanteilevorschüsse hereinzubringen. -/
  | fehlbetrag (cent : Nat)
  /-- Guthaben, gutzuschreiben. -/
  | guthaben (cent : Nat)
  | ausgeglichen
  deriving DecidableEq, Repr

/-- § 44 Abs 5: Der endgültige Beitrag gegen die Summe der Vorschüsse.
    @key 20001239/p44/abs5 -/
def abrechnen (endgueltig vorschuesse : Nat) : Abrechnung :=
  if vorschuesse < endgueltig then .fehlbetrag (endgueltig - vorschuesse)
  else if endgueltig < vorschuesse then .guthaben (vorschuesse - endgueltig)
  else .ausgeglichen

theorem abrechnung_beispiele_noesag :
    abrechnen 1000 900 = .fehlbetrag 100 ∧ abrechnen 900 1000 = .guthaben 100 ∧ abrechnen 900 900 = .ausgeglichen := by decide

/-- § 44 Abs 2: Ist der Antrag der Gemeinde auf einen Kostenbescheid am Tag `antrag` rechtzeitig (sechs Monate ab Bekanntgabe
    der Verpflichtung)? `antrag` ist der Tag, an dem der Antrag zur Post gegeben oder eingebracht wird; der Postlauf zählt nicht
    (§ 33 Abs 3 AVG). `none` vor 2020, wenn die Frist die Unterbrechung 2020 berührt (auch mit einem Ende am Samstag,
    21. März 2020) und für einen Antrag vor der Bekanntgabe.
    @key 20001239/p44/abs2 -/
def kostenbescheidAntragRechtzeitig (bekanntgabe antrag : Datum) : Option Wertung :=
  let ende := bekanntgabe.plusMonate 6
  if !gilt bekanntgabe || Verfahren.covidBeruehrt bekanntgabe ende || Datum.lt antrag bekanntgabe then none
  else some (rechtzeitigAvgOderArt5 ende antrag)

theorem kostenbescheid_beispiele :
    kostenbescheidAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some .ja ∧
      kostenbescheidAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some .nein ∧
      kostenbescheidAntragRechtzeitig ⟨2026, 1, 11⟩ ⟨2026, 7, 13⟩ = some .ja ∧
      kostenbescheidAntragRechtzeitig ⟨2020, 1, 15⟩ ⟨2020, 7, 1⟩ = none ∧
      kostenbescheidAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = none ∧
      kostenbescheidAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = some .ja := by decide +kernel

end AustrianLawLean.NOeSHAG.Kostentragung
