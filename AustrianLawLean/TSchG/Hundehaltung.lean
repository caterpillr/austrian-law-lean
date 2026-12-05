import AustrianLawLean.Grundlagen.Datum
/-!
# Hunde: Sachkunde, Kennzeichnung und Registrierung (§§ 12, 13, 24a TSchG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. TSchG § 12 (`NOR40245985`), § 13 (`NOR40263309`,
Abs 4 ab 1. Juli 2026), § 24a (`NOR40263317`), § 38 (`NOR40263338`, siehe `Tierquaelerei`).

Zitate:
* **§ 13 Abs 4 Satz 1 und 2 TSchG:** „Ab 1. Juli 2026 haben Personen, welche die Haltung von Hunden,
  Reptilien, Amphibien oder Papageienvögeln“ […] „anstreben, einen Nachweis allgemeiner Sachkunde durch
  Absolvierung eines Kurses im Ausmaß von mindestens vier Unterrichtseinheiten zu je 60 Minuten vor
  Aufnahme der Haltung dieser Tiere vorzuweisen. Zusätzlich dazu haben Halter von mindestens sechs
  Monate alten Hunden innerhalb von einem Jahr nach Aufnahme der Haltungen die Erfüllung einer
  zweistündigen Praxiseinheit mit dem jeweiligen Hund nachzuweisen.“
* **§ 13 Abs 4 Satz 3 TSchG:** „Abweichend von § 4 Z 1 ist jene Person Hundehalter im Sinne dieser
  Bestimmung, auf welche der Hund in der Datenbank gemäß § 24a registriert ist und das Tier im selben
  Haushalt gehalten wird.“
* **§ 24a Abs 3 Satz 1 und 2 TSchG:** „Alle im Bundesgebiet gehaltenen Hunde sind mittels eines
  zifferncodierten, elektronisch ablesbaren Microchips auf Kosten des Halters von einem Tierarzt bzw.
  einer Tierärztin kennzeichnen zu lassen. Jungtiere sind spätestens mit einem Alter von drei Monaten,
  jedenfalls aber vor der ersten Weitergabe so zu kennzeichnen.“
* **§ 24a Abs 4 Satz 1 TSchG:** „Jeder Halter von Hunden gemäß Abs. 3 ist verpflichtet, sein Tier binnen
  eines Monats nach der Kennzeichnung, Einreise oder Übernahme eines bereits gekennzeichneten Tieres -
  jedenfalls aber vor einer Weitergabe - unter Angabe der Daten gemäß Abs. 2 Z 1 lit. a bis g, Abs. 2
  Z 1 lit. i, Abs. 2 Z 2 lit. a bis f und Abs. 2 Z 2 lit. i bis j zu melden.“
* **§ 12 Abs 3 TSchG:** „Ohne Einwilligung des Erziehungsberechtigten dürfen Tiere an Minderjährige, die
  das 16. Lebensjahr nicht vollendet haben, nicht abgegeben werden.“
* **§ 38 Abs 3 TSchG** (Strafe für Verstöße gegen §§ 11 bis 32): bis 3 750 Euro, im Wiederholungsfall
  bis 7 500 Euro (Wortlaut in `Tierquaelerei`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TierschutzG §24a" --gericht Vwgh` (0 Treffer) und `"TierschutzG §13"`
(16 Treffer, Rechtssätze zur Haltereignung und Zurechnungsfähigkeit nach VStG; keine zu Abs 4, dessen
neue Fassung erst seit 1. Juli 2026 gilt). Keine Rechtssätze zitiert.

## Befunde

* **Kein Hund ohne Kurs ab 1. Juli 2026 (`ohne_kurs_nicht_erfuellt`):** Wer die Haltung ab dem
  1. Juli 2026 aufnimmt, braucht vor der Aufnahme einen Kurs von mindestens vier Unterrichtseinheiten;
  mit weniger gilt die Pflicht als nicht erfüllt. Wer vorher aufgenommen hat, ist von dieser Pflicht
  nicht betroffen (`vor_stichtag_nicht_erforderlich`).
* **Praxiseinheit nur für ältere Hunde (`praxiseinheit_nur_ab_sechs_monaten`):** Die zweistündige
  Praxiseinheit gilt nach dem Wortlaut für Halter von mindestens sechs Monate alten Hunden, binnen eines
  Jahres nach der Aufnahme.
* **Kennzeichnung und Meldung (`meldung_frist`):** Die Meldung ist rechtzeitig, wenn sie höchstens einen
  Monat nach der Kennzeichnung liegt.

**Annahmen:** Daten sind `Grundlagen.Datum` (früher Zahlen im Format jjjjmmtt); „ein Jahr“ und „ein Monat“
rechnen mit `Grundlagen.Datum.plusJahre` und `Grundlagen.Datum.plusMonate` (Klemmregel am Monatsende; der Vergleich mit der
früheren Zahlenrechnung ergibt dasselbe, weil kein Datum zwischen dem letzten Tag des Monats und dem nicht
vorhandenen Tag liegt). „Mindestens sechs Monate
alt“ wird am Tag der Aufnahme geprüft (der Wortlaut lässt auch ein späteres Erreichen des Alters offen).
Die Pflicht nach § 13 Abs 4 gilt im Modell nur, wenn die Aufnahme ab dem 1. Juli 2026 liegt.

## Nicht modelliert

* Inhalte und Ausnahmen der Verordnung nach § 13 Abs 4, Anerkennung früherer Ausbildungen, Haltung
  von Reptilien, Amphibien und Papageienvögeln, Hundehalter-Begriff (Satz 3: registrierte Person im
  selben Haushalt).
* Die Datenfelder des § 24a Abs 2, die Meldung durch Tierärzte (Abs 4c), Löschung (Abs 6), Zuchtkatzen.
* Die Strafbemessung im Rahmen des § 38 Abs 3 und die Ermahnung bei Geringfügigkeit (Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TSchG.Hundehaltung

/-- Kalendertag: der gemeinsame Datumstyp `Grundlagen.Datum`. -/
abbrev Datum := Grundlagen.Datum

/-- § 13 Abs 4: Stichtag, der 1. Juli 2026. -/
def stichtag : Datum := ⟨2026, 7, 1⟩

/-- § 13 Abs 4 Satz 1: Mindestzahl der Unterrichtseinheiten (je 60 Minuten) des Sachkundekurses. -/
def mindestEinheiten : Nat := 4

/-- Ergebnis einer Pflicht. `nichtErforderlich` ist kein „erfüllt“. -/
inductive Pflicht where
  /-- Die Pflicht besteht und ist erfüllt. -/
  | erfuellt
  /-- Die Pflicht besteht und ist nicht erfüllt. -/
  | nichtErfuellt
  /-- Die Pflicht besteht nach dem Modell nicht. -/
  | nichtErforderlich
  deriving DecidableEq, Repr

/-- Ein Datum ein Jahr später (§ 13 Abs 4 Satz 2: „innerhalb von einem Jahr“). -/
def plusEinJahr (d : Datum) : Datum := Grundlagen.Datum.plusJahre d 1

/-- Ein Datum einen Monat später (§ 24a Abs 4: „binnen eines Monats“); fehlt der Tag im Folgemonat,
    der letzte Tag des Folgemonats. -/
def plusEinMonat (d : Datum) : Datum := Grundlagen.Datum.plusMonate d 1

/-- § 13 Abs 4 Satz 1: Sachkundekurs mit mindestens vier Unterrichtseinheiten vor der Aufnahme der
    Haltung, wenn die Aufnahme ab dem 1. Juli 2026 liegt. -/
def sachkunde (aufnahme : Datum) (einheiten : Nat) : Pflicht :=
  if Grundlagen.Datum.lt aufnahme stichtag then .nichtErforderlich
  else if mindestEinheiten ≤ einheiten then .erfuellt else .nichtErfuellt

/-- § 13 Abs 4 Satz 2: Praxiseinheit von zwei Stunden mit dem Hund, binnen eines Jahres nach der
    Aufnahme, wenn der Hund bei der Aufnahme mindestens sechs Monate alt ist und die Aufnahme ab dem
    1. Juli 2026 liegt. `praxis` ist das Datum der Praxiseinheit (`none`: noch nicht absolviert). -/
def praxiseinheit (aufnahme : Datum) (alterMonate : Nat) (heute : Datum) (praxis : Option Datum)
    (stunden : Nat) : Pflicht :=
  if Grundlagen.Datum.lt aufnahme stichtag || alterMonate < 6 then .nichtErforderlich
  else match praxis with
    | some d => if 2 ≤ stunden && Grundlagen.Datum.le d (plusEinJahr aufnahme) then .erfuellt else .nichtErfuellt
    | none => if Grundlagen.Datum.le heute (plusEinJahr aufnahme) then .erfuellt else .nichtErfuellt

/-- § 24a Abs 3 Satz 2: Jungtiere sind spätestens mit drei Monaten zu kennzeichnen. -/
def kennzeichnungRechtzeitig (alterBeiKennzeichnungMonate : Nat) : Bool :=
  alterBeiKennzeichnungMonate ≤ 3

/-- § 24a Abs 4 Satz 1: Meldung binnen eines Monats nach der Kennzeichnung, Einreise oder Übernahme. -/
def meldungRechtzeitig (kennzeichnung meldung : Datum) : Bool :=
  Grundlagen.Datum.le meldung (plusEinMonat kennzeichnung)

/-- § 12 Abs 3: Ein Verstoß liegt vor, wenn ein Tier an eine minderjährige Person unter 16 Jahren ohne
    Einwilligung des Erziehungsberechtigten abgegeben wird. -/
def abgabeVerstoss (alterJahre : Nat) (einwilligung : Bool) : Bool :=
  alterJahre < 16 && !einwilligung

/-- § 38 Abs 3: Höchststrafe in Cent für Verstöße gegen §§ 12 bis 32 (3 750 Euro, bei Wiederholung
    7 500 Euro). -/
def hoechststrafe (wiederholung : Bool) : Nat := if wiederholung then 750000 else 375000

/-- Befund: Wer die Haltung ab dem 1. Juli 2026 aufnimmt, erfüllt die Sachkundepflicht nur mit
    mindestens vier Unterrichtseinheiten. -/
theorem ohne_kurs_nicht_erfuellt (a : Datum) (e : Nat) (h : Grundlagen.Datum.le stichtag a = true) :
    sachkunde a e = .erfuellt ↔ mindestEinheiten ≤ e := by
  unfold sachkunde
  have : Grundlagen.Datum.lt a stichtag = false := Grundlagen.Datum.lt_eq_false_of_le _ _ h
  simp [this]

/-- Befund: Vor dem Stichtag besteht die Pflicht im Modell nicht. -/
theorem vor_stichtag_nicht_erforderlich (a : Datum) (e : Nat) (h : Grundlagen.Datum.lt a stichtag = true) :
    sachkunde a e = .nichtErforderlich := by
  simp [sachkunde, h]

/-- Befund: Für Hunde unter sechs Monaten (bei der Aufnahme) gibt es keine Praxiseinheit. -/
theorem praxiseinheit_nur_ab_sechs_monaten (a : Datum) (m : Nat) (h : Datum) (s : Nat) (p : Option Datum) (hm : m < 6) :
    praxiseinheit a m h p s = .nichtErforderlich := by
  simp [praxiseinheit, hm]

/-- Befund: Ein Monat nach der Kennzeichnung ist die Meldung noch rechtzeitig, danach nicht mehr
    (Beispiele im selben Jahr und über den Jahreswechsel). -/
theorem meldung_frist :
    meldungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ = true ∧ meldungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ = false ∧
    meldungRechtzeitig ⟨2026, 12, 15⟩ ⟨2027, 1, 15⟩ = true ∧ meldungRechtzeitig ⟨2026, 12, 15⟩ ⟨2027, 1, 16⟩ = false := by
  decide

/-- Befund: Die Höchststrafe wird bei Wiederholung nie niedriger. -/
theorem hoechststrafe_wiederholung (b : Bool) : hoechststrafe false ≤ hoechststrafe b := by
  cases b <;> decide

/-- Beispiele: Jeder Ausgang der Pflichten wird erreicht. -/
example :
    sachkunde ⟨2026, 8, 1⟩ 4 = .erfuellt ∧ sachkunde ⟨2026, 8, 1⟩ 3 = .nichtErfuellt ∧
    sachkunde ⟨2026, 6, 1⟩ 0 = .nichtErforderlich ∧
    praxiseinheit ⟨2026, 8, 1⟩ 8 ⟨2027, 2, 1⟩ (some ⟨2026, 10, 1⟩) 2 = .erfuellt ∧
    praxiseinheit ⟨2026, 8, 1⟩ 8 ⟨2027, 9, 1⟩ none 0 = .nichtErfuellt ∧
    praxiseinheit ⟨2026, 8, 1⟩ 8 ⟨2027, 2, 1⟩ (some ⟨2026, 10, 1⟩) 1 = .nichtErfuellt ∧
    praxiseinheit ⟨2026, 8, 1⟩ 2 ⟨2027, 9, 1⟩ none 0 = .nichtErforderlich ∧
    kennzeichnungRechtzeitig 3 = true ∧ kennzeichnungRechtzeitig 4 = false ∧
    abgabeVerstoss 15 false = true ∧ abgabeVerstoss 15 true = false ∧ abgabeVerstoss 16 false = false ∧
    hoechststrafe false = 375000 ∧ hoechststrafe true = 750000 := by
  decide

end AustrianLawLean.TSchG.Hundehaltung
