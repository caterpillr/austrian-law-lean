import AustrianLawLean.KtnGHG.Voranschlag

/-!
# Kärntner Gemeindehaushaltsgesetz: Investitionen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Gemeindehaushaltsgesetz (K-GHG), Gesetzesnummer 20000355, Fassung vom 27. Dezember 2026, CC BY 4.0:

* **§ 15 Abs 2 und 3** (`LKT40018393`, seit 18. November 2023; davor `LKT40013253`): „Ein investives Einzelvorhaben ist gegeben,
  wenn die Anschaffungs- und Herstellungskosten für bewegliche oder unbewegliche Investitionsgüter bei Gemeinden a) fünf
  Prozent der Summe des Abschnittes 92 „Öffentliche Abgaben“ der Finanzierungsrechnung gemäß Anlage 2 der VRV 2015 des
  zweitvorangegangen Finanzjahres oder b) den Betrag von Euro 250.000.- übersteigen. Bei Gemeindeverbänden ist ein investives
  Einzelvorhaben gegeben, wenn die Anschaffungs- und Herstellungskosten für bewegliche oder unbewegliche Investitionsgüter den
  Betrag von Euro 250.000.- übersteigen.“ Sonstige Investition: die Kosten übersteigen „den Betrag von Euro 1000.-“, „höchstens
  den jeweiligen Betrag für investive Einzelvorhaben“; vor dem 18. November 2023 „Euro 400.-“.
* **§ 15 Abs 4:** „Investitionen dürfen nur in Auftrag gegeben oder in Angriff genommen werden, wenn die dafür vorgesehenen
  Mittelaufbringungen eingegangen sind oder deren rechtzeitiger Eingang rechtlich und tatsächlich sichergestellt ist sowie im
  Fall der Genehmigungspflicht des investiven Einzelvorhabens die erforderliche Genehmigung gemäß § 104 Abs. 6 oder 7 K-AGO
  vorliegt.“
* **§ 16 Abs 1** (`LKT40018394`): „Die Veranschlagung als Investition ist nur zulässig, wenn die dafür erforderlichen
  Mittelverwendungen durch zweckgebundene Mittelaufbringungen bedeckt sind.“
* **§ 17 Abs 1** (`LKT40013255`): „Vor der Veranschlagung eines investiven Einzelvorhabens sind Berechnungen a) des
  Auftragswerts sowie b) der Folgekosten durchzuführen.“

## Geltungsbeginn

§§ 1 bis 22 sind am Tag nach der Kundmachung in Kraft getreten und erstmals für den Voranschlag 2020 anzuwenden. Die Funktionen
nehmen den Tag der Investition und geben vor dem 1. Jänner 2020 `none`; die Grenze der sonstigen Investition ist vor dem 18.
November 2023 400 Euro. Klagenfurt und Villach: `none` (§ 1 Abs 3). Funktionen ohne Träger und Tag (etwa `beginnBedingungen`,
`ueberEinzelgrenze`) prüfen Beginn und Träger nicht.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen: Norm `GHG Krnt 2019` § 15 (VwGH, LVwG) ohne Treffer. Die Volltextsuche nach ‚Kärntner Gemeindehaushaltsgesetz‘ in den
Entscheidungstexten des VwGH, VfGH und OGH blieb ohne Treffer, beim LVwG ergab sie eine Entscheidung zu Kanalgebühren ohne
Aussage zu den hier umgesetzten Bestimmungen. Übrige Paragraphen: nicht abgefragt.

## Eingaben

* **Finanzjahre 2020 und 2021:** Nach Art. V Abs 10 der Anlage (LGBl. Nr. 80/2019, `LKT40018411`) ist für die Wertgrenzen des § 15 Abs 2
  „die Summe des Abschnittes 92“ nach der VRV 1997 „des zuletzt beschlossenen Rechnungsabschlusses“ heranzuziehen, nicht die des
  zweitvorangegangenen Jahres. `abschnitt92` ist dann dieser Betrag.
* **Gemeindeverbände:** `abschnitt92` ist die Summe der Beiträge und Umlagen (§ 1 Abs 2).

## Lesarten

* **Übersteigen** heißt: die Grenze selbst zählt noch nicht. „a) … oder b) … übersteigen“ liest das Modell als: eine der beiden
  Grenzen genügt.
* **Gemeindeverbände:** Ihnen nennt § 15 Abs 2 keine Prozentgrenze.
* **Unter der Grenze der sonstigen Investition** ist die Anschaffung keine Investition im Sinn des Abs 3 (`keine`).

## Befunde

* **Die kleinere Gemeinde hat die niedrigere Grenze (`einzel_grenze_klein`).** Liegt ein Zwanzigstel der Abgaben unter 250 000
  Euro, gilt das Zwanzigstel; darüber hilft der feste Betrag.

## Nicht modelliert

§ 15 Abs 1 (Begriff der Investition, Einheit des Vorhabens), § 16 Abs 2 (Liste der zweckgebundenen Aufbringungen) und Abs 3,
§ 17 Abs 2 und 3, §§ 18 bis 20 (Nachweise und Vorlagen).
-/

-- Modultabelle: §§ 15, 16 Abs 1, 17 Abs 1 K-GHG | `einzel_grenze_klein`, `einzel_grenze_gross`, `ohne_genehmigung_nicht_beginnen`

namespace AustrianLawLean.KtnGHG.Investition

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnGHG.Voranschlag (Traeger)

/-- Antwort nur ab dem 1. Jänner 2020 und nicht für Klagenfurt und Villach. -/
def giltAm {α : Type} (t : Traeger) (stichtag : Datum) (x : α) : Option α :=
  if t = .klagenfurtOderVillach ∨ Datum.lt stichtag ⟨2020, 1, 1⟩ then none else some x

/-- Wie eine Anschaffung einzuordnen ist. -/
inductive Investitionsart where
  | einzelvorhaben
  | sonstige
  | keine
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Übersteigen die Kosten (Cent) eine der Grenzen? Bei Gemeinden fünf Prozent der Abgaben des zweitvorangegangenen
Jahres oder 250 000 Euro, bei Verbänden nur der feste Betrag. -/
def ueberEinzelgrenze (t : Traeger) (abschnitt92 kosten : Nat) : Bool :=
  decide (25000000 < kosten) || (t == .gemeinde && decide (abschnitt92 * 5 < kosten * 100))

/-- Unter der Grenze der sonstigen Investition liegt `kosten` (Cent) nicht: 1000 Euro, vor dem 18. November 2023 400 Euro. -/
def sonstigeUntergrenze (stichtag : Datum) : Nat := if Datum.lt stichtag ⟨2023, 11, 18⟩ then 40000 else 100000

/-- § 15 Abs 2 und 3: Einordnung einer Anschaffung. -/
def einordnung (t : Traeger) (abschnitt92 kosten : Nat) (stichtag : Datum) : Option Investitionsart :=
  giltAm t stichtag
    (if ueberEinzelgrenze t abschnitt92 kosten then .einzelvorhaben
     else if sonstigeUntergrenze stichtag < kosten then .sonstige else .keine)

/-- Bei einer Gemeinde mit kleinen Abgaben reicht ein Cent über dem Zwanzigstel. -/
theorem einzel_grenze_klein (a k : Nat) (h : a * 5 < k * 100) : ueberEinzelgrenze .gemeinde a k = true := by
  simp [ueberEinzelgrenze, h]

/-- Über 250 000 Euro ist es immer ein Einzelvorhaben, bei Gemeinden wie bei Verbänden. -/
theorem einzel_grenze_gross (t : Traeger) (a k : Nat) (h : 25000000 < k) : ueberEinzelgrenze t a k = true := by
  simp [ueberEinzelgrenze, h]

/-- Beispiel: Abgaben 1 000 000 Euro (Zwanzigstel 50 000 Euro). -/
example : einordnung .gemeinde 100000000 5000000 ⟨2027, 3, 1⟩ = some .sonstige ∧
    einordnung .gemeinde 100000000 5000001 ⟨2027, 3, 1⟩ = some .einzelvorhaben ∧
    einordnung .gemeindeverband 100000000 25000000 ⟨2027, 3, 1⟩ = some .sonstige ∧
    einordnung .gemeindeverband 100000000 25000001 ⟨2027, 3, 1⟩ = some .einzelvorhaben ∧
    einordnung .gemeinde 1000000000 100000 ⟨2027, 3, 1⟩ = some .keine ∧
    einordnung .gemeinde 1000000000 100001 ⟨2027, 3, 1⟩ = some .sonstige ∧
    einordnung .gemeinde 1000000000 40001 ⟨2023, 11, 17⟩ = some .sonstige ∧
    einordnung .gemeinde 1000000000 40001 ⟨2023, 11, 18⟩ = some .keine ∧
    einordnung .gemeinde 1000000000 40000 ⟨2023, 11, 17⟩ = some .keine ∧
    einordnung .klagenfurtOderVillach 100000000 30000000 ⟨2027, 3, 1⟩ = none ∧
    einordnung .gemeinde 100000000 30000000 ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- § 104 Abs 6 K-AGO: Bedarf das investive Einzelvorhaben der Genehmigung der Landesregierung? Bei Gemeinden über zehn Prozent
der Abgaben oder über 1 000 000 Euro, bei Verbänden nur über 1 000 000 Euro. Vor dem 1. Jänner 2023 `none` (die damalige Fassung
des § 104 ist nicht modelliert). -/
def genehmigungspflichtig (t : Traeger) (abschnitt92 kosten : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else giltAm t stichtag (ueberEinzelgrenze t abschnitt92 kosten &&
    (decide (100000000 < kosten) || (t == .gemeinde && decide (abschnitt92 * 10 < kosten * 100))))

example : genehmigungspflichtig .gemeinde 100000000 10000000 ⟨2027, 3, 1⟩ = some false ∧
    genehmigungspflichtig .gemeinde 100000000 10000001 ⟨2027, 3, 1⟩ = some true ∧
    genehmigungspflichtig .gemeinde 10000000000 100000000 ⟨2027, 3, 1⟩ = some false ∧
    genehmigungspflichtig .gemeinde 10000000000 100000001 ⟨2027, 3, 1⟩ = some true ∧
    genehmigungspflichtig .gemeindeverband 100 100000000 ⟨2027, 3, 1⟩ = some false ∧
    genehmigungspflichtig .gemeindeverband 100 100000001 ⟨2027, 3, 1⟩ = some true ∧
    genehmigungspflichtig .gemeinde 100000000 10000001 ⟨2022, 12, 31⟩ = none := by decide +kernel

/-- Was zum Beginn vorliegt. -/
structure Stand where
  mittelEingegangen : Wertung := .offen
  eingangGesichert : Wertung := .offen
  genehmigt : Wertung := .offen

/-- § 15 Abs 4: Sind die dort genannten Bedingungen für Auftrag oder Beginn erfüllt? Die Mittel müssen eingegangen oder ihr
rechtzeitiger Eingang gesichert sein; ist das Vorhaben genehmigungspflichtig, muss zusätzlich die Genehmigung vorliegen. -/
def beginnBedingungen (pflicht : Bool) (s : Stand) : Wertung :=
  (s.mittelEingegangen.oder s.eingangGesichert).und (if pflicht then s.genehmigt else .ja)

/-- Fehlt die erforderliche Genehmigung, sind die Bedingungen nicht erfüllt, auch wenn das Geld da ist. -/
theorem ohne_genehmigung_nicht_beginnen (a b : Wertung) : beginnBedingungen true ⟨a, b, .nein⟩ = .nein := by
  cases a <;> cases b <;> decide

example : beginnBedingungen false ⟨.ja, .nein, .nein⟩ = .ja ∧ beginnBedingungen false ⟨.nein, .ja, .nein⟩ = .ja ∧
    beginnBedingungen false ⟨.nein, .nein, .ja⟩ = .nein ∧ beginnBedingungen true ⟨.ja, .nein, .ja⟩ = .ja ∧
    beginnBedingungen true ⟨.ja, .nein, .offen⟩ = .offen := by decide

/-- § 16 Abs 1: Die Veranschlagung als Investition ist nur zulässig, wenn die Mittelverwendungen zweckgebunden bedeckt sind. Eine
fehlende Bedeckung schließt sie aus; die Bedeckung allein ergibt `offen`. -/
def alsInvestitionVeranschlagbar (zweckgebundenBedeckt : Wertung) : Wertung :=
  match zweckgebundenBedeckt with
  | .nein => .nein
  | _ => .offen

example : alsInvestitionVeranschlagbar .nein = .nein ∧ alsInvestitionVeranschlagbar .ja = .offen := by decide

/-- § 17 Abs 1: Sind vor der Veranschlagung eines investiven Einzelvorhabens beide Berechnungen durchgeführt? -/
def vorarbeitenErledigt (auftragswertBerechnet folgekostenBerechnet : Bool) : Bool :=
  auftragswertBerechnet && folgekostenBerechnet

example : vorarbeitenErledigt true true = true ∧ vorarbeitenErledigt true false = false ∧
    vorarbeitenErledigt false true = false := by decide

end AustrianLawLean.KtnGHG.Investition
