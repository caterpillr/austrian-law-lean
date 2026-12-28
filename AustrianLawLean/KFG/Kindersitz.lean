import AustrianLawLean.Grundlagen.Wertung

/-!
# Kindersicherung im Auto (§ 106 Abs 5 KFG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. KFG 1967 (Gesetzesnummer `10011384`): § 106 (`NOR40251915`).

* **§ 106 Abs 5 (Z 1 und 2):** „Der Lenker hat dafür zu sorgen, dass Kinder bis zur Vollendung des 14. Lebensjahres, die 1. 135 cm und
  größer sind, auf einem Sitzplatz eines Kraftfahrzeuges, der mit einem Sicherheitsgurt ausgerüstet ist, nur befördert werden, wenn
  sie den Sicherheitsgurt bestimmungsgemäß gebrauchen, 2. kleiner als 135 cm sind, in Kraftwagen, ausgenommen Fahrzeuge der Klassen M2
  und M3, nur befördert werden, wenn dabei geeignete, der Größe und dem Gewicht der Kinder entsprechende Rückhalteeinrichtungen
  verwendet werden“.

* **Autos ohne Gurte:** Kinder unter 3 Jahren dürfen nicht mitfahren, ältere nur hinten.
* **Airbag:** Eine Babyschale gegen die Fahrtrichtung ist vor einem aktiven Front-Airbag verboten.
* **Taxi:** Der Kindersitz ist nicht Pflicht. Ohne Kindersitz muss das Kind aber hinten sitzen.
* **Seit wann:** Die Fassung gilt seit 21. April 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §106` 17 Treffer, OGH 11, VfGH 2, alle gelesen.

* **VwGH Ro 2015/02/0002, 30. 1. 2015** (`ECLI:AT:VWGH:2015:RO2015020002.J01`), ebenso 2008/02/0257 (24. 10. 2008): Die Ausnahme für Taxis gilt nur für bezahlte Fahrten, nicht für private Fahrten mit dem Taxi.
* **VwGH 2007/02/0251, 25. 6. 2008** (`ECLI:AT:VWGH:2008:2007020251.X02`): In einem Notstand ist die Fahrt ohne Kindersitz nicht strafbar, aber nur, solange der Notstand dauert.

## Nicht modelliert

Die Sitzbank ohne Gurt in einem Auto, das sonst Gurte hat. Die Zahl der Plätze: `KFG.Mitfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 106 Abs 5 und 6 KFG: Kindersitz und Gurt für Kinder, Autos ohne Gurte, Airbag, Kinder in Bus und Taxi | `kind_ohne_sitz`, `kind_im_taxi`, `babyschale_airbag`

namespace AustrianLawLean.KFG.Kindersitz

open Grundlagen.Wertung (Wertung)

/-- Was der Lenker im Pkw verlangen muss. -/
inductive Sicherung
  | rueckhalteeinrichtung
  | gurt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 106 Abs 5 Z 1 und 2: die Sicherung im Pkw nach Alter (vollendete Lebensjahre) und Körpergröße in Zentimetern.
`nichtGeregelt` heißt nur: nicht nach Abs 5; die Gurtpflicht Erwachsener steht in Abs 2.
@key 10011384/p106/abs5/satz1, 10011384/p106/abs5/z1, 10011384/p106/abs5/z2 -/
def sicherung (alter groesseCm : Nat) : Sicherung :=
  if 14 ≤ alter then .nichtGeregelt
  else if 135 ≤ groesseCm then .gurt
  else .rueckhalteeinrichtung

/-- Unter 14 ist immer eine Sicherung verlangt, ab 14 sagt Abs 5 nichts. -/
theorem kind_ohne_sitz (a g : Nat) : sicherung a g = .nichtGeregelt ↔ 14 ≤ a := by
  unfold sicherung
  by_cases h : 14 ≤ a
  · simp [h]
  · by_cases hg : 135 ≤ g <;> simp [h, hg]

/-- Die Größe 135 cm entscheidet. -/
theorem kindersitz_groesse_grenze : sicherung 8 134 = .rueckhalteeinrichtung ∧ sicherung 8 135 = .gurt := by decide

/-- § 106 Abs 5 vorletzter Satz: Darf ein Kind unter 14 in einem Auto mitfahren, das weder Gurte noch Rückhalteeinrichtungen hat? Gilt nicht für Busse.
@key 10011384/p106/abs5/s1/satz1 -/
def autoOhneGurteErlaubt (alter : Nat) (vordersitz : Bool) : Bool := decide (14 ≤ alter) || (decide (3 ≤ alter) && !vordersitz)

/-- Der Front-Airbag vor dem Sitz. -/
inductive Airbag
  | keiner
  | aktiv
  /-- Ausgeschaltet, oder er schaltet sich bei einer Babyschale selbst ab. -/
  | ausgeschaltet
  deriving DecidableEq, Repr

/-- § 106 Abs 5 letzter Satz: Darf der Kindersitz auf diesem Platz stehen? `gegenFahrtrichtung`: Das Kind schaut nach hinten.
@key 10011384/p106/abs5/s1/satz2 -/
def airbagErlaubtSitz (gegenFahrtrichtung : Bool) (a : Airbag) : Bool := !(gegenFahrtrichtung && a == .aktiv)

/-- Wer im Bus darauf achten muss, dass das Kind gesichert ist. -/
inductive Zustaendig
  | lenker
  | begleitperson
  /-- Abs 5 Z 3 verlangt hier nichts. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 106 Abs 5 Z 3: Wer sorgt im Bus dafür, dass ein Kind Gurt oder Kindersitz verwendet? `linienverkehr`: Linienbus. `begleitung`: Eine erwachsene Begleitperson fährt mit.
@key 10011384/p106/abs5/z3/satz1, 10011384/p106/abs5/z3/satz2 -/
def imBus (alter : Nat) (linienverkehr begleitung : Bool) : Zustaendig :=
  if linienverkehr || decide (alter < 3) || decide (14 ≤ alter) then .niemand else if begleitung then .begleitperson else .lenker

/-- Fälle, in denen die Kindersicherung nicht vorgeschrieben ist (Abs 6). -/
inductive Ausnahme
  | keine
  /-- Besondere Verkehrslage. `rechtfertigt`: Sie rechtfertigt es, das Kind nicht zu sichern. -/
  | verkehrslage (rechtfertigt : Wertung)
  /-- Schwerste körperliche Beeinträchtigung des Kindes. -/
  | koerperlichUnmoeglich
  | einsatzOderPolizei
  /-- Taxi. `bezahlt`: bezahlte Fahrt. `schuelertransport`: Schülertransport nach Abs 10. -/
  | taxi (bezahlt schuelertransport : Bool)
  | rettung
  /-- Zugmaschine, Motorkarren oder selbstfahrende Arbeitsmaschine. -/
  | traktor
  deriving DecidableEq, Repr

/-- § 106 Abs 6: Fällt die Pflicht weg, das Kind zu sichern?
@key 10011384/p106/abs6/satz1, 10011384/p106/abs6/z1, 10011384/p106/abs6/z2, 10011384/p106/abs6/z3, 10011384/p106/abs6/z4, 10011384/p106/abs6/z5, 10011384/p106/abs6/z6 -/
def befreit (a : Ausnahme) : Wertung :=
  match a with
  | .keine => .nein
  | .verkehrslage w => w
  | .taxi bezahlt schuelertransport => Wertung.ofBool (bezahlt && !schuelertransport)
  | _ => .ja

/-- § 106 Abs 6 letzter Satz: Darf das Kind ohne Rückhalteeinrichtung auf dem Vordersitz mitfahren, wenn die Pflicht nach Abs 6 wegfällt? `none`: Die Pflicht fällt nicht sicher weg.
@key 10011384/p106/abs6/s1 -/
def ungesichertVorne (a : Ausnahme) : Option Bool :=
  if befreit a != .ja then none else match a with
    | .verkehrslage _ | .traktor => some true
    | _ => some false

/-- **Auto ohne Gurte:** unter 3 gar nicht, bis 14 nur hinten. -/
theorem kind_im_auto_ohne_gurte :
    autoOhneGurteErlaubt 2 false = false ∧ autoOhneGurteErlaubt 3 false = true ∧ autoOhneGurteErlaubt 3 true = false ∧ autoOhneGurteErlaubt 13 true = false ∧ autoOhneGurteErlaubt 14 true = true := by decide

/-- **Babyschale vorne:** nur ohne aktiven Airbag. -/
theorem babyschale_airbag :
    airbagErlaubtSitz true .aktiv = false ∧ airbagErlaubtSitz true .ausgeschaltet = true ∧ airbagErlaubtSitz true .keiner = true ∧ airbagErlaubtSitz false .aktiv = true := by decide

/-- **Reisebus:** Von 3 bis 13 sorgt der Lenker dafür, bei einer Gruppe mit erwachsener Begleitung diese. -/
theorem kind_im_reisebus :
    imBus 2 false false = .niemand ∧ imBus 3 false false = .lenker ∧ imBus 13 false true = .begleitperson ∧ imBus 14 false false = .niemand ∧ imBus 8 true false = .niemand := by decide

/-- **Taxi:** Bei einer bezahlten Fahrt kein Kindersitz nötig, das Kind muss dann aber hinten sitzen. -/
theorem kind_im_taxi :
    befreit (.taxi true false) = .ja ∧ befreit (.taxi false false) = .nein ∧ befreit (.taxi true true) = .nein ∧ ungesichertVorne (.taxi true false) = some false ∧ ungesichertVorne (.taxi false false) = none ∧
    befreit .keine = .nein ∧ befreit .rettung = .ja ∧ befreit .einsatzOderPolizei = .ja ∧ befreit .koerperlichUnmoeglich = .ja ∧ befreit .traktor = .ja ∧ befreit (.verkehrslage .offen) = .offen ∧
    ungesichertVorne .rettung = some false ∧ ungesichertVorne .einsatzOderPolizei = some false ∧ ungesichertVorne .koerperlichUnmoeglich = some false ∧ ungesichertVorne .traktor = some true ∧ ungesichertVorne (.verkehrslage .ja) = some true := by decide

end AustrianLawLean.KFG.Kindersitz
