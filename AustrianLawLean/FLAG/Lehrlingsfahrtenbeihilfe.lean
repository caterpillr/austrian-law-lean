import AustrianLawLean.FLAG.Schulfahrtbeihilfe
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fahrtenbeihilfe für Lehrlinge (§§ 30m bis 30p FLAG 1967)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10008220. § 30m (`NOR40124762`), § 30n (`NOR40269652`),
§ 30o (`NOR40269653`), § 30p (`NOR40217817`).

Zitate:
* **§ 30m Abs 3:** „Die Fahrtenbeihilfe wird gewährt, wenn der kürzeste Weg zwischen der Wohnung im Inland und der
  betrieblichen Ausbildungsstätte bzw. der kürzeste Weg zwischen der Wohnung im Inland und dem Zweitwohnsitz am Ort oder in
  der Nähe des Ortes der betrieblichen Ausbildungsstätte in einer Richtung mindestens 2 km lang ist; für behinderte Lehrlinge
  wird Fahrtenbeihilfe auch dann gewährt, wenn dieser Weg weniger als 2 km lang und die Zurücklegung dieses Weges ohne
  Benutzung eines Verkehrsmittels nicht zumutbar ist.“
* **§ 30m Abs 5 Satz 1:** „Kein Anspruch auf Fahrtenbeihilfe besteht für Lehrlinge, welche eine unentgeltliche Beförderung
  oder die Lehrlingsfreifahrt auf dem Weg zwischen der Wohnung und der betrieblichen Ausbildungsstätte oder auf einem Teil
  dieses Weges in Anspruch nehmen können.“
* **§ 30m Abs 6:** „Kein Anspruch auf Fahrtenbeihilfe besteht für den fallweisen Besuch von betrieblichen Ausbildungsstätten.“
* **§ 30n Abs 1:** „Die Fahrtenbeihilfe für Lehrlinge beträgt, wenn der Weg zwischen der Wohnung und der betrieblichen
  Ausbildungsstätte in jeder Richtung wenigstens dreimal pro Woche zurückgelegt wird, bei einer Wegstrecke in einer Richtung
  a) bis 10 km monatlich 24 €, b) über 10 km monatlich 36 €.“
* **§ 30n Abs 2 (Teil):** „a) bis einschließlich 50 km monatlich 19 €, b) über 50 km bis einschließlich 100 km monatlich 32 €,
  c) über 100 km bis einschließlich 300 km monatlich 42 €, d) über 300 km bis einschließlich 600 km monatlich 50 €, e) über
  600 km monatlich 58 €.“
* **§ 30o Abs 2 Satz 1:** „Die Fahrtenbeihilfe für Lehrlinge wird für jeden Monat gewährt, in dem der Lehrling auf Grund
  eines gültigen Lehrverhältnisses in Ausbildung steht, in einem Kalenderjahr jedoch höchstens für neun Monate.“
* **§ 30o Abs 4 Satz 1 und 2:** „Für Fahrten im Linienverkehr, die mit einem Verbund-Lehrlingsfahrausweis zu einem bestimmten
  Pauschalpreis pro Kalenderjahr möglich sind, steht eine Fahrtenbeihilfe nach § 30n für insgesamt höchstens 11 Monate pro
  Kalenderjahr und höchstens bis zu jenem, um den pauschalen Eigenanteil von 29,60 € reduzierten Betrag zu, welcher für diesen
  Lehrlingsfahrausweis notwendigerweise zu entrichten ist.“ „Erstreckt sich der Anspruch auf eine derartige Fahrtenbeihilfe
  nicht über das gesamte Kalenderjahr, steht die Fahrtenbeihilfe pro Anspruchsmonat in Höhe von 1/12 des um 29,60 €
  verminderten Pauschalpreises für diesen Lehrlingsfahrausweis zu.“
* **§ 30o Abs 5 Satz 2 bis 4:** „Für einen allfälligen Restweg zwischen der Wohnung und der betrieblichen Ausbildungsstätte
  über 2 km pro Richtung wird die nach Abs. 4 ermittelte Fahrtenbeihilfe um die zustehende monatliche Pauschalabgeltung nach
  § 30n Abs. 1 aufgestockt.“ „Für Familienheimfahrten auf Reststrecken über 2 km pro Richtung wird die nach Abs. 4 ermittelte
  Fahrtenbeihilfe bis zu einer Weglänge von 10 km um monatlich 5 Euro aufgestockt.“ „Übersteigt die Reststrecke 10 km, wird
  der Auszahlungsbetrag nach Abs. 4 um die zustehende monatliche Pauschalabgeltung nach § 30n Abs. 2 aufgestockt.“
* **§ 30p Abs 1 Satz 3:** „Der Antrag ist beim Finanzamt Österreich für jedes Kalenderjahr nach Ablauf dieses Kalenderjahres,
  längstens bis zum Ablauf des nachfolgenden Kalenderjahres einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 30n Abs 1 in der Fassung BGBl. I Nr. 25/2025 gilt ab 1. Jänner 2026 (§ 55 Abs 69 Z 2; davor 5,10 € bis 10 km oder im
Ortsgebiet und 7,30 € darüber, `NOR40036151`). § 30o Abs 4 in der Fassung mit 29,60 € gilt ab 1. September 2026 und ab dem
Schuljahr 2026/27 (§ 55 Abs 69 Z 3; davor 19,60 €, `NOR40143526`). Die Funktionen geben davor `none`. Bei § 30o Abs 4
rechnet die Beihilfe je Kalenderjahr, der Zusatz „ab dem Schuljahr 2026/27“ lässt für das Kalenderjahr 2026 offen, welcher
Betrag gilt: `verbundHoechstensCent` gibt für 2026 `none` und rechnet ab 2027. `anspruch`, `monateHoechstens` und
`antragsfrist` beschreiben die geltende Fassung.

## Rechtsprechung

Abfragen: `ris.py judikatur "FamLAG 1967 §30m" --gericht Vwgh`, `§30o` und `§30p`: 0 Treffer; `§30n`: 1 Treffer (VwGH
2004/15/0008, `ECLI:AT:VWGH:2006:2004150008.X02`, zur Lehrlingsfreifahrt vor Einführung der Heimfahrtbeihilfe des § 30n Abs 2).

## Befunde

* **Ein Teil des Weges genügt zum Ausschluss (`teilstrecke_frei_schliesst_aus`):** Kann der Lehrling auch nur auf einem Teil
  des Weges frei fahren, gibt es keine Fahrtenbeihilfe (§ 30m Abs 5). Bei der Schulfahrtbeihilfe bleibt für einen Rest ab
  2 km ein Anspruch (§ 30b Abs 1 Satz 3).
* **Der Restweg von genau 10 km ist der Sprung (`heimfahrt_sprung`):** Bei Familienheimfahrten sind es bis 10 km 5 €, darüber
  die Stufe des § 30n Abs 2, also mindestens 19 €.
* **Neun Monate, mit Verbundfahrausweis bis elf (`monate_verbund_mehr`):** § 30o Abs 2 und Abs 4 nennen verschiedene
  Höchstzahlen.

## Lesarten

* **§ 30o Abs 4 Satz 2** nennt 1/12 des verminderten Preises je Anspruchsmonat, wenn der Anspruch nicht das „gesamte
  Kalenderjahr“ erfasst; Satz 1 lässt aber höchstens elf Monate zu. Ob elf Anspruchsmonate das gesamte Jahr sind (Höchstbetrag
  voll) oder nicht (11/12), sagt der Wortlaut nicht: `verbundCent` nimmt das als Wertung `ganzesJahr`.
* **§ 30o Abs 5 Satz 2 und 4** (»zustehende monatliche Pauschalabgeltung«): Das Modell wählt die Stufe nach der Länge des
  Restwegs bzw. der Reststrecke (Satz 4 stellt auf die Reststrecke ab). Die Gegenlesart nimmt die ganze Strecke; bei 2 001 m
  Restweg von 12 km gibt das Modell 24 €, die Gegenlesart 36 € (Beispiel).
* **§ 30o Abs 4 Satz 3** (kein weiterer Abzug bei nachgewiesenem Eigenanteil): Das Modell liest ihn so, dass dann der Preis
  nicht um 29,60 € vermindert wird. Der Satz spricht vom Abzug „von der auszuzahlenden Fahrtenbeihilfe“.
* **§ 30p Abs 1 Satz 3:** Das Fristende am 31. Dezember wird nach § 108 Abs 3 BAO verschoben (wie bei der Schulfahrtbeihilfe).

## Nicht modelliert

* § 30m Abs 4 (maßgebliche Ausbildungsstätte bei Wechsel): Die Wegstrecke ist Eingabe.
* § 30o Abs 1 (einmal je Lehrling), Abs 4 Satz 3 nur in der genannten Lesart, § 30p Abs 2 (Bestätigung des Lehrberechtigten)
  nur als Eingabe, Abs 3 (Zuständigkeit), Abs 4 Satz 1 (einmal nach Ablauf), § 30q (Unpfändbarkeit, Gebühren).

* @nicht-modelliert 10008220/p30m/abs4: Maßgebliche Ausbildungsstätte bei Wechsel oder mehreren im Lehrvertrag; die Weglänge ist Eingabe.
* @nicht-modelliert 10008220/p30o/abs1: Nur einmal je Lehrling: die Funktionen rechnen je Lehrling.
* @nicht-modelliert 10008220/p30p/abs2: Bestätigung des Lehrberechtigten als Nachweis.
* @nicht-modelliert 10008220/p30p/abs3: Zuständigkeit und Bescheid.
* @nicht-modelliert 10008220/p30p/abs4: Einmalige Gewährung nach Ablauf des Jahres; Verweis auf § 30h.
* @nicht-modelliert 10008220/p30p/abs1/satz1-2: Antragserfordernis und sinngemäße Anwendung des § 10 Abs 5; nur die Antragsfrist ist gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30m, 30n, 30o, 30p FLAG 1967 | `teilstrecke_frei_schliesst_aus`, `heimfahrt_sprung`, `monate_verbund_mehr`, `zweitunterkunft_wie_schulfahrt`

namespace AustrianLawLean.FLAG.Lehrlingsfahrtenbeihilfe

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr)

/-- Ab diesem Tag gelten die Beträge des § 30n. -/
def abBetraege : Datum := ⟨2026, 1, 1⟩

/-- Wessen Familienbeihilfe (§ 30m Abs 1 und 2). -/
inductive Familienbeihilfe where
  | gewaehrt
  /-- Kein Anspruch nur wegen einer gleichartigen ausländischen Beihilfe (§ 4 Abs 1). -/
  | nurWegenAuslandsbeihilfe
  | nein
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Lehrling und seinem Weg. -/
structure Lage where
  familienbeihilfe : Familienbeihilfe
  anerkanntesLehrverhaeltnis : Bool
  /-- Ausbildungsstätte im Bundesgebiet oder im grenznahen Gebiet im Ausland. -/
  staetteErfasst : Bool
  /-- Länge des kürzesten Weges in einer Richtung in Metern (Wohnung bis Ausbildungsstätte oder bis Zweitwohnsitz). -/
  wegMeter : Nat
  behindert : Bool
  /-- Der Weg ist ohne Verkehrsmittel zumutbar (nur für behinderte Lehrlinge von Bedeutung). -/
  ohneVerkehrsmittelZumutbar : Bool
  /-- Unentgeltliche Beförderung oder Lehrlingsfreifahrt auf dem Weg oder einem Teil davon möglich. -/
  freiAufTeil : Bool
  /-- Unentgeltliche Beförderung zwischen Wohnung und Zweitunterkunft, ganz oder zum Teil. -/
  freiZurZweitunterkunft : Bool
  /-- Nur fallweiser Besuch der Ausbildungsstätte. -/
  fallweise : Bool
  /-- Eine Beförderung im Linienverkehr zum Pauschalpreis ist auf dieser Strecke möglich (§ 30o Abs 5 Satz 1). -/
  pauschalpreisMoeglich : Bool

/-- §§ 30m Abs 1 bis 3, 5 und 6 und § 30o Abs 5 Satz 1: besteht Anspruch dem Grunde nach auf die Pauschbeträge des § 30n?
    Ist die Beförderung zum Pauschalpreis möglich, schließt das den Anspruch auf dieser Strecke aus; dann rechnen
    `verbundCent`, `restwegCent` und `heimfahrtCent` (§ 30o Abs 4 und 5).

    @key 10008220/p30m/abs1
    @key 10008220/p30m/abs2
    @key 10008220/p30m/abs3
    @key 10008220/p30m/abs5
    @key 10008220/p30m/abs6
    @key 10008220/p30o/abs5/satz1 -/
def anspruch (l : Lage) : Bool :=
  l.familienbeihilfe != .nein && l.anerkanntesLehrverhaeltnis && l.staetteErfasst &&
  (decide (2000 ≤ l.wegMeter) || (l.behindert && !l.ohneVerkehrsmittelZumutbar)) &&
  !l.freiAufTeil && !l.freiZurZweitunterkunft && !l.fallweise && !l.pauschalpreisMoeglich

/-- § 30n Abs 1: Monatsbetrag in Cent nach der Wegstrecke, wenn der Weg wenigstens dreimal pro Woche zurückgelegt wird.
    `none`, wenn seltener (der Text nennt dafür keinen Betrag) oder vor dem 1. Jänner 2026.

    @key 10008220/p30n/abs1 -/
def pauschbetragCent (stichtag : Datum) (meter fahrtenProWoche : Nat) : Option Nat :=
  if Datum.lt stichtag abBetraege then none
  else if fahrtenProWoche < 3 then none
  else some (if meter ≤ 10000 then 2400 else 3600)

/-- § 30n Abs 2: Monatsbetrag in Cent bei Zweitunterkunft, nach der Entfernung. `none` vor dem 1. Jänner 2026 (die Stufen sind
    seit 2002 unverändert, aber nicht für frühere Fassungen geprüft).

    @key 10008220/p30n/abs2 -/
def zweitunterkunftCent (stichtag : Datum) (meter : Nat) : Option Nat :=
  if Datum.lt stichtag abBetraege then none
  else some (if meter ≤ 50000 then 1900 else if meter ≤ 100000 then 3200 else if meter ≤ 300000 then 4200
    else if meter ≤ 600000 then 5000 else 5800)

/-- § 30o Abs 2 und 3: In einem Monat mit verschieden hohen Beträgen (Abs 2 Satz 2 und 3, Abs 3: neben der
    Schulfahrtbeihilfe nach § 30c Abs 4) gilt der höhere.

    @key 10008220/p30o/abs2/satz2-3
    @key 10008220/p30o/abs3 -/
def hoechsterCent (betraege : List Nat) : Nat := betraege.foldl max 0

/-- § 30o Abs 2 und 4: Höchstzahl der Monate im Kalenderjahr.

    @key 10008220/p30o/abs2/satz1
    @key 10008220/p30o/abs4/satz1 -/
def monateHoechstens (verbund : Bool) : Nat := if verbund then 11 else 9

/-- § 30o Abs 4 Satz 1 und 3: Höchstbetrag im Kalenderjahr mit Verbund-Lehrlingsfahrausweis in Cent. Ist der Eigenanteil
    schon gezahlt und nachgewiesen, wird er nicht noch einmal abgezogen (Lesart). `none` bis 2026.

    @key 10008220/p30o/abs4/satz3 -/
def verbundHoechstensCent (jahr passCent : Nat) (eigenanteilNachgewiesen : Bool) : Option Nat :=
  if jahr < 2027 then none else some (if eigenanteilNachgewiesen then passCent else passCent - 2960)

/-- § 30o Abs 4: Betrag für `monate` Anspruchsmonate; `stufeCent` ist der Monatsbetrag nach § 30n. Erfasst der Anspruch „das
    gesamte Kalenderjahr“ (`ganzesJahr`), steht „nach § 30n“ der Monatsbetrag zu, „höchstens“ der verminderte Preis (Satz 1).
    Sonst je Monat ein Zwölftel des verminderten Preises (Satz 2). Liegt dieses Zwölftel-Ergebnis über dem, was § 30n gäbe,
    ist offen, ob Satz 1 auch hier begrenzt: `none`. `none` auch, wenn kein voller Cent entsteht (keine Rundungsregel), bei mehr
    als elf Monaten und wenn bei offenem `ganzesJahr` die beiden Ergebnisse verschieden sind.

    @key 10008220/p30o/abs4/satz2 -/
def verbundCent (jahr passCent stufeCent monate : Nat) (eigenanteilNachgewiesen : Bool) (ganzesJahr : Wertung.Wertung) :
    Option Nat :=
  if 11 < monate then none else
  match verbundHoechstensCent jahr passCent eigenanteilNachgewiesen with
  | none => none
  | some h =>
    let voll := min (stufeCent * monate) h
    let anteil : Option Nat :=
      if (h * monate) % 12 ≠ 0 then none
      else if h * monate / 12 ≤ stufeCent * monate then some (h * monate / 12) else none
    match ganzesJahr with
    | .ja => some voll
    | .nein => anteil
    | .offen => if anteil = some voll then anteil else none

/-- § 30o Abs 5 Satz 2: Aufstockung für einen Restweg zur Ausbildungsstätte, der beim Pauschalpreis-Fahrausweis bleibt: über
    2 km der Betrag nach § 30n Abs 1 für die Länge des Restwegs; sonst keine.

    @key 10008220/p30o/abs5/satz2 -/
def restwegCent (stichtag : Datum) (restMeter fahrtenProWoche : Nat) : Option Nat :=
  if restMeter ≤ 2000 then some 0 else pauschbetragCent stichtag restMeter fahrtenProWoche

/-- § 30o Abs 5 Satz 3 und 4: Aufstockung für Familienheimfahrten auf Reststrecken: bis 2 km nichts, bis 10 km 5 €, darüber
    der Betrag nach § 30n Abs 2.

    @key 10008220/p30o/abs5/satz3
    @key 10008220/p30o/abs5/satz4 -/
def heimfahrtCent (stichtag : Datum) (restMeter : Nat) : Option Nat :=
  if Datum.lt stichtag abBetraege then none
  else if restMeter ≤ 2000 then some 0 else if restMeter ≤ 10000 then some 500 else zweitunterkunftCent stichtag restMeter

/-- Wann ein Antrag nach § 30p Abs 1 eingebracht ist. -/
inductive Antrag where
  | zuFrueh
  | rechtzeitig
  | verspaetet
  deriving DecidableEq, Repr

/-- § 30p Abs 1 Satz 3: Der Antrag für das Kalenderjahr `jahr` ist nach dessen Ablauf bis zum Ablauf des folgenden
    Kalenderjahres einzubringen, mit Verschiebung nach § 108 Abs 3 BAO (**Lesart**).

    @key 10008220/p30p/abs1/satz3 -/
def antragsfrist (k : Kalender) (jahr : Nat) (eingang : Tag) : Antrag :=
  if eingang ≤ tagNr jahr 12 31 then .zuFrueh
  else if eingang ≤ AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (tagNr (jahr + 1) 12 31) then .rechtzeitig
  else .verspaetet

/-! ## Sätze -/

/-- § 30m Abs 5 Satz 1: Eine freie Teilstrecke schließt den Anspruch aus, wie lang der Rest auch ist. -/
theorem teilstrecke_frei_schliesst_aus (l : Lage) (h : l.freiAufTeil = true) : anspruch l = false := by
  simp [anspruch, h]

/-- § 30o Abs 5 Satz 3 und 4: Über 10 km Reststrecke ist die Aufstockung mindestens 19 €, bis 10 km höchstens 5 €. -/
theorem heimfahrt_sprung (stichtag : Datum) (h : Datum.lt stichtag abBetraege = false) (r : Nat) (hr : 10000 < r) :
    (∃ b, heimfahrtCent stichtag r = some b ∧ 1900 ≤ b) ∧ heimfahrtCent stichtag 10000 = some 500 := by
  have h1 : ¬ r ≤ 2000 := by omega
  have h2 : ¬ r ≤ 10000 := by omega
  refine ⟨?_, by simp [heimfahrtCent, h]⟩
  simp only [heimfahrtCent, h, zweitunterkunftCent, h1, h2, Bool.false_eq_true, ↓reduceIte]
  refine ⟨_, rfl, ?_⟩
  repeat' split
  all_goals omega

/-- § 30o Abs 2 und 4: Mit Verbundfahrausweis sind es mehr Monate. -/
theorem monate_verbund_mehr : monateHoechstens false < monateHoechstens true := by decide

/-- Die Stufen des § 30n Abs 2 sind die des § 30c Abs 4 (Schulfahrtbeihilfe), für Tage, an denen beide gerechnet werden. -/
theorem zweitunterkunft_wie_schulfahrt (stichtag : Datum) (h1 : Datum.lt stichtag abBetraege = false)
    (h2 : Datum.lt stichtag Schulfahrtbeihilfe.abFassung = false) (m : Nat) :
    zweitunterkunftCent stichtag m = Schulfahrtbeihilfe.zweitunterkunftCent stichtag m := by
  simp [zweitunterkunftCent, Schulfahrtbeihilfe.zweitunterkunftCent, h1, h2]

/-! ## Beispiele -/

/-- Muster: Lehrling mit Familienbeihilfe, 8 km Weg, nichts gratis. -/
def musterLage : Lage := ⟨.gewaehrt, true, true, 8000, false, false, false, false, false, false⟩

example : anspruch musterLage = true := by decide
example : anspruch { musterLage with familienbeihilfe := .nein } = false := by decide
example : anspruch { musterLage with familienbeihilfe := .nurWegenAuslandsbeihilfe } = true := by decide
example : anspruch { musterLage with wegMeter := 1999 } = false ∧ anspruch { musterLage with wegMeter := 2000 } = true := by
  decide
example : anspruch { musterLage with wegMeter := 1000, behindert := true } = true := by decide
example : anspruch { musterLage with wegMeter := 1000, behindert := true, ohneVerkehrsmittelZumutbar := true } = false := by
  decide
example : anspruch { musterLage with freiAufTeil := true } = false := by decide
example : anspruch { musterLage with fallweise := true } = false := by decide
example : anspruch { musterLage with pauschalpreisMoeglich := true } = false := by decide
example : anspruch { musterLage with anerkanntesLehrverhaeltnis := false } = false ∧
    anspruch { musterLage with staetteErfasst := false } = false ∧
    anspruch { musterLage with freiZurZweitunterkunft := true } = false := by decide

example : pauschbetragCent ⟨2026, 1, 1⟩ 10000 3 = some 2400 ∧ pauschbetragCent ⟨2026, 1, 1⟩ 10001 3 = some 3600 ∧
    pauschbetragCent ⟨2026, 1, 1⟩ 8000 2 = none ∧ pauschbetragCent ⟨2025, 12, 31⟩ 8000 5 = none := by decide

/-- Die Stufen der Zweitunterkunft schließen ihre Obergrenze ein. -/
example : zweitunterkunftCent ⟨2026, 1, 1⟩ 50000 = some 1900 ∧ zweitunterkunftCent ⟨2026, 1, 1⟩ 50001 = some 3200 ∧
    zweitunterkunftCent ⟨2026, 1, 1⟩ 100000 = some 3200 ∧ zweitunterkunftCent ⟨2026, 1, 1⟩ 100001 = some 4200 ∧
    zweitunterkunftCent ⟨2026, 1, 1⟩ 300000 = some 4200 ∧ zweitunterkunftCent ⟨2026, 1, 1⟩ 300001 = some 5000 ∧
    zweitunterkunftCent ⟨2026, 1, 1⟩ 600000 = some 5000 ∧ zweitunterkunftCent ⟨2026, 1, 1⟩ 600001 = some 5800 := by decide

example : hoechsterCent [1900, 3200] = 3200 ∧ hoechsterCent [] = 0 := by decide

/-- Fahrausweis zu 500 € im Jahr 2027, 36 € je Monat (12 km), neun Monate: höchstens 470,40 €; der ganze Anspruch nach § 30n
    sind 324 €; das Zwölftel-Ergebnis 352,80 € liegt darüber, also offen. Mit 48 € je Monat bleibt es. -/
example : verbundHoechstensCent 2027 50000 false = some 47040 ∧ verbundHoechstensCent 2027 50000 true = some 50000 ∧
    verbundHoechstensCent 2026 50000 false = none ∧ verbundCent 2027 50000 3600 9 false .ja = some 32400 ∧
    verbundCent 2027 50000 3600 9 false .nein = none ∧ verbundCent 2027 50000 4800 9 false .nein = some 35280 ∧
    verbundCent 2027 50000 4800 11 false .ja = some 47040 ∧ verbundCent 2027 50000 4800 11 false .offen = none ∧
    verbundCent 2027 50000 3600 0 false .ja = some 0 ∧ verbundCent 2027 50000 3600 12 false .ja = none := by decide

/-- Lesart und Gegenlesart zum Restweg: Stufe nach dem Restweg (2 001 m) oder nach der ganzen Strecke (12 km). -/
example : restwegCent ⟨2026, 9, 1⟩ 2001 5 = some 2400 ∧ pauschbetragCent ⟨2026, 9, 1⟩ 12000 5 = some 3600 := by decide

example : restwegCent ⟨2026, 9, 1⟩ 2000 5 = some 0 ∧ restwegCent ⟨2026, 9, 1⟩ 2001 5 = some 2400 ∧
    restwegCent ⟨2026, 9, 1⟩ 12000 5 = some 3600 := by decide
example : heimfahrtCent ⟨2026, 9, 1⟩ 2000 = some 0 ∧ heimfahrtCent ⟨2026, 9, 1⟩ 2001 = some 500 ∧
    heimfahrtCent ⟨2026, 9, 1⟩ 10001 = some 1900 := by decide

/-- Antrag für 2026: Silvester 2026 ist zu früh, der 31. Dezember 2027 (Freitag) noch rechtzeitig, der 1. Jänner 2028 nicht. -/
example :
    antragsfrist {} 2026 (tagNr 2026 12 31) = .zuFrueh ∧
    antragsfrist {} 2026 (tagNr 2027 12 31) = .rechtzeitig ∧
    antragsfrist {} 2026 (tagNr 2028 1 1) = .verspaetet := by decide

/-- Verschiebung: Der 31. Dezember 2028 ist ein Sonntag, der 1. Jänner 2029 ein Feiertag (im Kalender); letzter Tag ist der
    2. Jänner 2029. -/
example :
    antragsfrist ⟨[tagNr 2029 1 1], []⟩ 2027 (tagNr 2029 1 2) = .rechtzeitig ∧
    antragsfrist ⟨[tagNr 2029 1 1], []⟩ 2027 (tagNr 2029 1 3) = .verspaetet := by decide

end AustrianLawLean.FLAG.Lehrlingsfahrtenbeihilfe
