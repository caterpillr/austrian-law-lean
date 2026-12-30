import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Grenzwerte mittelgroßer Feuerungsanlagen (§ 18a)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 18a (`LWI40015394`), seit 13. Juli 2022. Die
Fassung vom 26. Jänner 2019 bis 12. Juli 2022 (`LWI40013300`) wurde verglichen: Die Tabellen und Fußnoten des Abs 2 und Abs 3 sind
gleich; Abs 4 befreite „Mittelgroße Feuerungsanlagen“ (jetzt „Bestehende mittelgroße Feuerungsanlagen“), Abs 6 gab es nicht.
Für Stichtage vor dem 26. Jänner 2019 liefert das Modell `nichtErfasst`.

Zitate (wörtlich, gekürzt mit […]):
* **§ 18a Abs 2 Z 1** (`LWI40015394`): „Für bereits vor dem 20. Dezember 2018 in Betrieb genommene mittelgroße Feuerungsanlagen mit
  einer Feuerungswärmeleistung von mindestens 1 MW und höchstens 5 MW mit Ausnahme von Motoren und Gasturbinen gelten ab dem
  01. Jänner 2030 folgende Emissionsgrenzwerte (mg/Nm³):“
* **§ 18a Abs 3** (`LWI40015394`): „hierfür sind die einzelnen Emissionsgrenzwerte nach Z 1 mit der Wärmeleistung der einzelnen
  Brennstoffe zu multiplizieren und das Produkt durch die Summe der Wärmeleistung aller Brennstoffe zu dividieren;“
* **§ 18a Abs 4** (`LWI40015394`): „Bestehende mittelgroße Feuerungsanlagen, die im gleitenden Durchschnitt über einen Zeitraum von
  fünf Jahren nicht mehr als 500 Betriebsstunden pro Jahr in Betrieb sind, sind von der Einhaltung der in Abs. 2 festgelegten
  Emissionsgrenzwerte befreit.“
* **§ 18a Abs 5** (`LWI40015394`): „Bereits vor dem 20. Dezember 2018 in Betrieb genommene mittelgroße Feuerungsanlagen, die Teil
  kleiner, isolierter Netze und isolierter Kleinstnetze sind, müssen ab dem 1. Januar 2030 den in Abs. 2 Z 1 bis 3 festgelegten
  Emissionsgrenzwerten entsprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 18a gilt seit dem 26. Jänner 2019. Für bestehende Anlagen nennt er eigene Tage, ab denen die Werte gelten (1. Jänner 2025 bzw.
2030); davor ist das Ergebnis `nochNicht`: § 18a setzt noch keinen Wert, andere Vorschriften (§§ 16, 17, FAV) bleiben unberührt.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: VwGH (Norm ‚WHLKG‘, Norm ‚WHeizG‘, Volltext), LVwG (Norm ‚WHLKG‘, Volltext), VfGH (Norm
‚WHLKG‘): jeweils keine Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Abs 4, „Bestehende“.** Seit 13. Juli 2022 befreit Abs 4 nur „Bestehende mittelgroße Feuerungsanlagen“; § 2 bestimmt den Ausdruck
  nicht. Der zweite Satz nennt aber weiterhin einen Staubwert „bei ab dem 20. Dezember 2018 in Betrieb genommenen Anlagen“. Ist
  „bestehend“ wie in Abs 5 „vor dem 20. Dezember 2018 in Betrieb genommen“, läuft dieser Satzteil leer. Für neuere Anlagen ist
  die Befreiung deshalb seit 13. Juli 2022 `offen` (`abs4_neu_offen`).
* **Abs 2 Z 4 Fußnote (3).** Sie nennt „400 mg/Nm³ bei Koksofengasen mit niedrigem Heizwert und 200 mg/Nm³ bei Koksofengasen mit
  niedrigem Heizwert in der Eisen- und Stahlindustrie“: zwei Werte für denselben Fall in der Stahlindustrie; dort ist das Ergebnis
  `offen`.
* **Abs 2 Z 3, Fußnoten (3) und (4) bzw. (5).** Für einen Dieselmotor mit Baubeginn vor dem 18. Mai 2006 und 1 bis 5 MW nennen
  sie verschiedene NOx-Werte, ohne eine Rangfolge: `offen`. Ebenso bei flüssigen Brennstoffen über 5 bis 20 MW (1 850 und 225).
* **Abs 2 Z 5 Fußnote (4) neben (5), (6) und (7).** Für Motoren in isolierten Netzen vor 2025 treffen der Übergangswert der
  Fußnote (4) und der Wert einer dieser Fußnoten zusammen; eine Rangfolge nennt der Text nicht: `offen`.
* **Abs 2 Z 5, Fußnoten (4) und (6), Zeichen vor „1.200 U/min“.** Das RIS zeigt vor der Drehzahl des Wertes 1 300 und des Wertes 225
  ein Bild statt eines Zeichens. Lesart: ‚höchstens 1 200 U/min‘, denn dieselbe Fußnote (4) nennt für „> 1.200 U/min“ einen anderen
  Wert (750); hieße das Bild ‚mindestens‘, stünden über 1 200 U/min beide Werte nebeneinander (`drehzahl_grenze`).
* **Abs 2 Z 5, Staub, Fußnoten (10) und (11).** Für einen Dieselmotor in einem isolierten Netz mit 1 bis 5 MW treffen bis 2025
  75 mg und 20 mg zusammen: `offen`.
* **Abs 2 Z 3, Fußnote (2), Koksofengas außerhalb der Eisen- und Stahlindustrie.** „bei Anlagen, die Koksofengase mit niedrigem
  Heizwert und 65 mg/Nm³ bei Anlagen, die Hochofengase mit niedrigem Heizwert in der Eisen- und Stahlindustrie verfeuern“: Ob der
  Zusatz zur Industrie auch für die 130 mg bei Koksofengas gilt, lässt der Satzbau offen; außerhalb der Industrie ist das Ergebnis
  `offen`. Z 1 und Z 2 knüpfen ihren Koksofengaswert ausdrücklich an die Industrie, dort gilt außerhalb der Tabellenwert.
* **Feste Brennstoffe in Motoren und Gasturbinen.** Die Tabellen der Z 3 und Z 5 haben dafür keine Spalte: `offen`.
* **„Bis 01.01.2025“.** Ob der 1. Jänner selbst noch erfasst ist, ist offen; an diesem Tag führt das Modell beide Werte.

## Befunde

* Für eine bestehende Anlage von 1 bis 5 MW gilt § 18a erst ab 2030, für eine größere außerhalb isolierter Netze ab 2025
  (`bestehend_beginn`, `bestehend_gross_beginn`).
* Ob eine nach dem 19. Dezember 2018 in Betrieb genommene Anlage mit höchstens 500 Betriebsstunden befreit ist, ist seit
  13. Juli 2022 offen (`abs4_neu_offen`).

## Nicht modelliert

* § 18a Abs 1 (Bezugsbedingungen): Die Messwerte sind bereits darauf umgerechnet.
* § 18a Abs 6 (strengere Werte durch Verordnung der Landesregierung): Ob eine solche Verordnung besteht, ist nicht geprüft; das
  Modell gibt die Werte des Gesetzes.
* Die Definitionen der Brennstoffe und Netze in § 2: Die Einordnung der Anlage ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 18a WHLKG 2015 | `bestehend_beginn`, `abs4_neu_offen`, `misch_zwischen`

namespace AustrianLawLean.WHLKG.Mittelgross

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die sechs Spalten der Tabellen (bei Motoren und Turbinen nur die letzten vier). -/
inductive Brennstoff where
  | festeBiomasse
  | andereFeste
  | gasoel
  | andereFluessig
  | erdgas
  | andereGase
  deriving DecidableEq, Repr

/-- Die drei Schadstoffe der Tabellen. -/
inductive Stoff where
  | so2
  | nox
  | staub
  deriving DecidableEq, Repr

/-- Die Bauart: Motoren (§ 2 Z 36), Gasturbinen oder sonstige mittelgroße Feuerungsanlagen. -/
inductive Bauart where
  | dieselmotor
  | zweistoffmotor
  | sonstigerMotor
  | gasturbine
  | sonstige
  deriving DecidableEq, Repr

def Bauart.motor : Bauart → Bool
  | .dieselmotor => true
  | .zweistoffmotor => true
  | .sonstigerMotor => true
  | _ => false

/-- Die Anlage und was die Fußnoten über sie wissen wollen. -/
structure Anlage where
  /-- Feuerungswärmeleistung in kW (§ 2 Z 35: mittelgroß ab 1 MW, unter 50 MW). -/
  leistungKw : Nat
  /-- Tag der Inbetriebnahme. -/
  inbetriebnahme : Datum
  bauart : Bauart
  brennstoff : Brennstoff
  /-- Die Anlage verfeuert ausschließlich feste Holzbiomasse. -/
  nurHolz : Bool
  stroh : Bool
  schweroel : Bool
  biogas : Bool
  /-- Koksofengas mit niedrigem Heizwert. -/
  koksofengas : Bool
  /-- Hochofengas mit niedrigem Heizwert. -/
  hochofengas : Bool
  /-- Die Anlage steht in der Eisen- und Stahlindustrie. -/
  eisenStahl : Bool
  /-- Teil eines kleinen isolierten Netzes oder isolierten Kleinstnetzes (§ 2 Z 31 und 32). -/
  isoliertesNetz : Bool
  /-- Motor, mit dessen Bau vor dem 18. Mai 2006 begonnen wurde. -/
  bauVor2006 : Bool
  /-- Drehzahl des Motors in U/min. -/
  drehzahl : Nat
  /-- Stickstoffgehalt des Schweröls in Hundertstelprozent (30 sind 0,3 %). -/
  stickstoff : Nat
  /-- Last der Gasturbine in Prozent. -/
  lastProzent : Nat
  deriving Repr

/-- Eine Anlage ohne Besonderheiten, die Ausgangsgröße der Beispiele. -/
def muster (kw : Nat) (inbetriebnahme : Datum) (bauart : Bauart) (brennstoff : Brennstoff) : Anlage :=
  ⟨kw, inbetriebnahme, bauart, brennstoff, false, false, false, false, false, false, false, false, false, 1500, 0, 100⟩

/-- Was § 18a zu einer Anlage an einem Tag sagt. -/
inductive Grenze where
  | hoechstens (mgProNm3 : Nat)
  /-- Die Tabelle nennt keinen Wert („-“). -/
  | keine
  /-- § 18a setzt für diese Anlage noch keinen Wert. -/
  | nochNicht
  /-- Der Wortlaut lässt mehrere Werte zu. -/
  | offen
  /-- Keine mittelgroße Feuerungsanlage oder Stichtag vor dem 26. Jänner 2019. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Beginn der Fassung mit § 18a. -/
def giltAb : Datum := ⟨2019, 1, 26⟩

/-- Der Stichtag der Unterscheidung bestehend/neu. -/
def neuAb : Datum := ⟨2018, 12, 20⟩

/-- Vor dem 20. Dezember 2018 in Betrieb genommen. -/
def Anlage.bestehend (a : Anlage) : Bool := Datum.lt a.inbetriebnahme neuAb

/-- Fester Brennstoff. -/
def Anlage.fest (a : Anlage) : Bool := a.brennstoff == .festeBiomasse || a.brennstoff == .andereFeste

/-- Aus dem Tabellenwert und den zutreffenden Fußnotenwerten: ohne Fußnote gilt der Tabellenwert; nennen die zutreffenden Fußnoten denselben
Wert, gilt dieser; verschiedene Werte sind `offen`. -/
def aus (tabelle : Option Nat) : List Nat → Grenze
  | [] => (match tabelle with | some n => .hoechstens n | none => .keine)
  | w :: rest => if rest.all (· == w) then .hoechstens w else .offen

/-- Eine Fußnote „Bis 01.01.2025“: davor gilt ihr Wert, am 1. Jänner 2025 ist offen, ob ihr Wert oder der Tabellenwert gilt, danach der
Tabellenwert. -/
def bis2025 (stichtag : Datum) (wert : Nat) (tabelle : Option Nat) : List Nat :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then [wert]
  else if stichtag = ⟨2025, 1, 1⟩ then wert :: (match tabelle with | some n => [n] | none => [])
  else []

/-- Betrieb mit gasförmigem Brennstoff; folgt aus dem Brennstoff, für den gefragt wird. -/
def Anlage.gasBetrieb (a : Anlage) : Bool := a.brennstoff == .erdgas || a.brennstoff == .andereGase

/-- Koksofengas in der Stahlindustrie. -/
def Anlage.koksStahl (a : Anlage) : Bool := a.koksofengas && a.eisenStahl

/-- Z 1: bestehende Anlagen von 1 bis 5 MW, ohne Motoren und Gasturbinen. -/
def z1 (a : Anlage) (s : Stoff) : Grenze :=
  match s, a.brennstoff with
  | .so2, .festeBiomasse => if a.nurHolz then .keine else aus (some 200) (if a.stroh then [300] else [])
  | .so2, .andereFeste => aus (some 1100) []
  | .so2, .andereFluessig => aus (some 350) []
  | .so2, .andereGase => aus (some 200) (if a.koksStahl then [400] else [])
  | .so2, _ => .keine
  | .nox, .gasoel => .hoechstens 200
  | .nox, .erdgas => .hoechstens 250
  | .nox, .andereGase => .hoechstens 250
  | .nox, _ => .hoechstens 650
  | .staub, .festeBiomasse => .hoechstens 50
  | .staub, .andereFeste => .hoechstens 50
  | .staub, .andereFluessig => .hoechstens 50
  | .staub, _ => .keine

/-- Z 2: bestehende Anlagen über 5 MW, ohne Motoren und Gasturbinen. -/
def z2 (stichtag : Datum) (a : Anlage) (s : Stoff) : Grenze :=
  let bis20 := decide (a.leistungKw ≤ 20000)
  match s, a.brennstoff with
  | .so2, .festeBiomasse => if a.nurHolz then .keine else aus (some 200) (if a.stroh then [300] else [])
  | .so2, .andereFeste => aus (some 400) (if bis20 then [1100] else [])
  | .so2, .andereFluessig =>
      if bis20 && a.schweroel && Datum.lt stichtag ⟨2030, 1, 1⟩ then .hoechstens 850
      else if bis20 && a.schweroel && stichtag == ⟨2030, 1, 1⟩ then .offen
      else .hoechstens 350
  | .so2, .andereGase => aus (some 35) ((if a.koksStahl then [400] else []) ++ (if a.biogas then [170] else []))
  | .so2, _ => .keine
  | .nox, .gasoel => .hoechstens 200
  | .nox, .erdgas => .hoechstens 200
  | .nox, .andereGase => .hoechstens 250
  | .nox, _ => .hoechstens 650
  | .staub, .festeBiomasse => aus (some 30) (if bis20 then [50] else [])
  | .staub, .andereFeste => aus (some 30) (if bis20 then [50] else [])
  | .staub, .andereFluessig => .hoechstens 30
  | .staub, _ => .keine

/-- Die Fußnoten (3) und (4) bzw. (5) der Z 3 für NOx bei Motoren mit flüssigem Brennstoff. -/
def z3MotorFluessig (a : Anlage) (gasoel : Bool) : List Nat :=
  (if (a.bauart == .dieselmotor && a.bauVor2006) || (a.bauart == .zweistoffmotor && !a.gasBetrieb) then [1850] else []) ++
  (if decide (1000 ≤ a.leistungKw) && decide (a.leistungKw ≤ 5000) then [250] else []) ++
  (if !gasoel && decide (5000 < a.leistungKw) && decide (a.leistungKw ≤ 20000) then [225] else [])

/-- Z 3: bestehende Motoren und Gasturbinen. -/
def z3 (a : Anlage) (s : Stoff) : Grenze :=
  match s with
  | .so2 =>
    (match a.brennstoff with
    | .andereFluessig => .hoechstens 120
    | .andereGase =>
      if (a.koksofengas || a.hochofengas) && !a.eisenStahl then .offen
      else aus (some 15) ((if a.biogas then [60] else []) ++ (if a.koksStahl then [130] else []) ++
        (if a.hochofengas && a.eisenStahl then [65] else []))
    | _ => .keine)
  | .nox =>
    if a.bauart == .gasturbine then
      if decide (a.lastProzent ≤ 70) then .keine
      else .hoechstens (if a.brennstoff == .erdgas then 150 else 200)
    else (match a.brennstoff with
      | .gasoel => aus (some 190) (z3MotorFluessig a true)
      | .andereFluessig => aus (some 190) (z3MotorFluessig a false)
      | _ => aus (some 190) (if a.bauart == .zweistoffmotor && a.gasBetrieb then [380] else []))
  | .staub =>
    (match a.brennstoff with
    | .andereFluessig => aus (some 10) (if decide (1000 ≤ a.leistungKw) && decide (a.leistungKw ≤ 20000) then [20] else [])
    | _ => .keine)

/-- Z 4: neue Anlagen ohne Motoren und Gasturbinen. -/
def z4 (stichtag : Datum) (a : Anlage) (s : Stoff) : Grenze :=
  let bis5 := decide (a.leistungKw ≤ 5000)
  let bis20 := decide (a.leistungKw ≤ 20000)
  match s, a.brennstoff with
  | .so2, .festeBiomasse => if a.nurHolz then .keine else .hoechstens 200
  | .so2, .andereFeste => .hoechstens 400
  | .so2, .andereFluessig => aus (some 350) (if a.isoliertesNetz then bis2025 stichtag 700 (some 350) else [])
  | .so2, .andereGase =>
      aus (some 35) ((if a.koksofengas then (if a.eisenStahl then [400, 200] else [400]) else []) ++ (if a.biogas then [100] else []))
  | .so2, _ => .keine
  | .nox, .festeBiomasse => aus (some 300) (if bis5 then [500] else [])
  | .nox, .andereFeste => aus (some 300) (if bis5 then [500] else [])
  | .nox, .gasoel => .hoechstens 200
  | .nox, .andereFluessig =>
      aus (some 300) (if a.isoliertesNetz && a.schweroel && decide (a.stickstoff ≤ 30) then
        bis2025 stichtag (if decide (a.stickstoff < 20) then 360 else 450) (some 300) else [])
  | .nox, .erdgas => .hoechstens 100
  | .nox, .andereGase => .hoechstens 200
  | .staub, .festeBiomasse => aus (some 20) (if bis5 then [50] else if bis20 then [30] else [])
  | .staub, .andereFeste => aus (some 20) (if bis5 then [50] else if bis20 then [30] else [])
  | .staub, .andereFluessig => aus (some 20) (if bis5 then [50] else [])
  | .staub, _ => .keine

/-- Fußnote (4) der Z 5: die Werte „Bis zum 01.01.2025“ für Motoren in kleinen isolierten Netzen. Der Wert 1 300 gilt nach der Lesart im
Kopf bis einschließlich 1 200 U/min. Der Wert 1 850 für Dieselmotoren über
20 MW hängt nicht an der Drehzahl; bei mehr als 1 200 U/min nennt die Fußnote zugleich 750. -/
def z5Isoliert (a : Anlage) : List Nat :=
  match a.bauart with
  | .zweistoffmotor => [if a.gasBetrieb then 380 else 1850]
  | .dieselmotor =>
    (if 20000 < a.leistungKw then [1850] else if a.drehzahl ≤ 1200 then [1300] else []) ++
    (if 1200 < a.drehzahl then [750] else [])
  | _ => []

/-- Z 5: neue Motoren und Gasturbinen, ohne die Ausnahme der Fußnote (3) (siehe `z5Motorstunden`). -/
def z5 (stichtag : Datum) (a : Anlage) (s : Stoff) : Grenze :=
  match s with
  | .so2 =>
    (match a.brennstoff with
    | .andereFluessig =>
      aus (some 120) (if a.isoliertesNetz && a.bauart == .dieselmotor then bis2025 stichtag 590 (some 120) else [])
    | .andereGase => aus (some 15) (if a.biogas then [40] else [])
    | _ => .keine)
  | .nox =>
    if a.bauart == .gasturbine then
      if decide (a.lastProzent ≤ 70) then .keine
      else (match a.brennstoff with
        | .erdgas => .hoechstens 50
        | .andereFluessig => aus (some 75) (if a.isoliertesNetz then bis2025 stichtag 550 (some 75) else [])
        | _ => .hoechstens 75)
    else
      let basis := if a.brennstoff == .erdgas then 95 else 190
      let iso := if a.isoliertesNetz then (z5Isoliert a).flatMap (fun w => bis2025 stichtag w (some basis)) else []
      let fuenf := if (a.brennstoff == .gasoel || a.brennstoff == .andereFluessig) && a.bauart == .zweistoffmotor && !a.gasBetrieb
        then [225] else []
      let sechs := if a.brennstoff == .andereFluessig && a.bauart == .dieselmotor && decide (a.drehzahl ≤ 1200) &&
        decide (a.leistungKw ≤ 20000) then [225] else []
      let sieben := if a.brennstoff == .erdgas && a.bauart == .zweistoffmotor && a.gasBetrieb then [190] else []
      aus (some basis) (iso ++ fuenf ++ sechs ++ sieben)
  | .staub =>
    (match a.brennstoff with
    | .andereFluessig =>
      aus (some 10) ((if a.isoliertesNetz && a.bauart == .dieselmotor then bis2025 stichtag 75 (some 10) else []) ++
        (if decide (a.leistungKw ≤ 5000) then [20] else []))
    | _ => .keine)

/-- Ab wann Abs 2 für eine bestehende Anlage gilt: 1. Jänner 2030 bis 5 MW und in isolierten Netzen (Abs 5), sonst 1. Jänner 2025. -/
def beginnBestehend (a : Anlage) : Datum :=
  if a.leistungKw ≤ 5000 || a.isoliertesNetz then ⟨2030, 1, 1⟩ else ⟨2025, 1, 1⟩

/-- § 18a Abs 2 und 5: der Grenzwert an einem Stichtag.
@key 20000505/p18a/abs2
@key 20000505/p18a/abs5
@nicht-modelliert 20000505/p18a/abs1: Bezugsbedingungen; die Messwerte sind darauf umgerechnet
@nicht-modelliert 20000505/p18a/abs6: strengere Werte durch Verordnung der Landesregierung -/
def grenze (stichtag : Datum) (a : Anlage) (s : Stoff) : Grenze :=
  if Datum.lt stichtag giltAb || decide (a.leistungKw < 1000) || decide (50000 ≤ a.leistungKw) then .nichtErfasst
  else if a.bestehend && Datum.lt stichtag (beginnBestehend a) then .nochNicht
  else if a.bauart != .sonstige && a.fest then .offen
  else if a.bestehend then
    if a.bauart == .sonstige then (if a.leistungKw ≤ 5000 then z1 a s else z2 stichtag a s)
    else z3 a s
  else if a.bauart == .sonstige then z4 stichtag a s
  else z5 stichtag a s

/-- § 18a Abs 2 Z 5 Fußnote (3): Motoren mit jährlich 500 bis 1 500 Betriebsstunden „können“ ausgenommen werden, wenn Primärmaßnahmen
angewendet werden und die Werte der Fußnote (4) erfüllt sind: Ermessen, nie automatisch.
@key 20000505/p18a/abs2/z5 -/
def z5Motorstunden (a : Anlage) (stunden : Nat) (primaerUndFn4 : Bool) (ausgenommen : Wertung) : Wertung :=
  if a.bestehend || !a.bauart.motor || decide (stunden < 500) || decide (1500 < stunden) || !primaerUndFn4 then .nein
  else ausgenommen

/-! ## Mehrere Brennstoffe (Abs 3) -/

/-- Die Summe der Wärmeleistungen. -/
def summeLeistung (l : List (Nat × Nat)) : Nat := (l.map (·.2)).sum

/-- Die Summe aus Grenzwert mal Wärmeleistung. -/
def gewichtet (l : List (Nat × Nat)) : Nat := (l.map (fun p => p.1 * p.2)).sum

/-- § 18a Abs 3: Hält der Messwert den nach Wärmeleistung gewichteten Grenzwert ein? Die Paare sind (Grenzwert, Wärmeleistung) je Brennstoff;
ohne Leistung `none`. Kreuzmultipliziert, damit nichts gerundet wird.
@key 20000505/p18a/abs3 -/
def mischEingehalten (l : List (Nat × Nat)) (messwert : Nat) : Option Bool :=
  if summeLeistung l = 0 then none else some (decide (messwert * summeLeistung l ≤ gewichtet l))

/-! ## Die Befreiung bei wenigen Betriebsstunden (Abs 4) -/

/-- § 18a Abs 4: Liegt der gleitende Durchschnitt der letzten fünf Jahre bei höchstens 500 Betriebsstunden? `none` bei anderer Zahl von
Jahren. -/
def wenigStunden (jahre : List Nat) : Option Bool :=
  if jahre.length = 5 then some (decide (jahre.sum ≤ 2500)) else none

/-- Der Tag, seit dem Abs 4 nur „Bestehende“ Anlagen nennt. -/
def abs4Neu : Datum := ⟨2022, 7, 13⟩

/-- § 18a Abs 4 Satz 1: Ist die Anlage von den Werten des Abs 2 befreit? Unter 1 MW und ab 50 MW stellt sich die Frage nicht
(Abs 2 gilt dort nicht): `offen`, siehe `grenze` (`nichtErfasst`). Für Anlagen, die nicht vor dem 20. Dezember 2018 in Betrieb
genommen wurden, ist das seit dem 13. Juli 2022 `offen`.
@key 20000505/p18a/abs4 -/
def befreit (stichtag : Datum) (a : Anlage) (jahre : List Nat) : Wertung :=
  if Datum.lt stichtag giltAb || decide (a.leistungKw < 1000) || decide (50000 ≤ a.leistungKw) then .offen
  else match wenigStunden jahre with
    | none => .offen
    | some false => .nein
    | some true => if a.bestehend || Datum.lt stichtag abs4Neu then .ja else .offen

/-- § 18a Abs 4 Satz 2: Werden in einer nach Satz 1 befreiten Anlage (das prüft diese Funktion nicht, siehe `befreit`) feste Brennstoffe verfeuert, gilt für Staub 200 mg (bestehend) bzw. 100 mg (neu). -/
def staubTrotzBefreiung (a : Anlage) : Option Nat :=
  if a.fest then some (if a.bestehend then 200 else 100) else none

/-! ## Sätze -/

/-- Eine bestehende Anlage bis 5 MW hat vor 2030 keinen Wert nach § 18a, eine größere außerhalb isolierter Netze schon ab 2025. -/
theorem bestehend_beginn (s : Datum) (a : Anlage) (q : Stoff) (hb : a.bestehend = true) (h1 : Datum.lt s giltAb = false)
    (h2 : 1000 ≤ a.leistungKw) (h3 : a.leistungKw ≤ 5000) (h4 : Datum.lt s ⟨2030, 1, 1⟩ = true) : grenze s a q = .nochNicht := by
  have h5 : ¬ a.leistungKw < 1000 := by omega
  have h6 : ¬ 50000 ≤ a.leistungKw := by omega
  simp [grenze, hb, h1, h5, h6, beginnBestehend, h3, h4]

example : grenze ⟨2029, 12, 31⟩ (muster 5000 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .nochNicht :=
  bestehend_beginn _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)
example : grenze ⟨2030, 1, 1⟩ (muster 5000 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .hoechstens 250 := by decide
example : grenze ⟨2025, 1, 1⟩ (muster 5001 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .hoechstens 200 := by decide
example : grenze ⟨2024, 12, 31⟩ (muster 5001 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .nochNicht := by decide

/-- Ein Tabellenwert mit Fußnoten ist nie `nochNicht`. -/
theorem aus_ne_nochNicht (t : Option Nat) (l : List Nat) : aus t l ≠ .nochNicht := by
  cases l with
  | nil => cases t <;> simp [aus]
  | cons w rest => simp only [aus]; split <;> simp

/-- Über 5 MW und außerhalb isolierter Netze fehlt ein Wert des § 18a genau bis Ende 2024: Seit 1. Jänner 2025 ist das Ergebnis nie
`nochNicht`. -/
theorem bestehend_gross_beginn (s : Datum) (a : Anlage) (q : Stoff) (hb : a.bestehend = true) (h1 : Datum.lt s giltAb = false)
    (h2 : 5000 < a.leistungKw) (h3 : a.leistungKw < 50000) (hi : a.isoliertesNetz = false) :
    grenze s a q = .nochNicht ↔ Datum.lt s ⟨2025, 1, 1⟩ = true := by
  have h4 : ¬ a.leistungKw ≤ 5000 := by omega
  have h5 : ¬ a.leistungKw < 1000 := by omega
  have h6 : ¬ 50000 ≤ a.leistungKw := by omega
  have hz2 : z2 s a q ≠ .nochNicht := by
    unfold z2
    cases q <;> cases a.brennstoff <;> dsimp only <;> repeat' split
    all_goals first | exact aus_ne_nochNicht _ _ | simp
  have hz3 : z3 a q ≠ .nochNicht := by
    unfold z3
    cases q <;> cases a.brennstoff <;> dsimp only <;> repeat' split
    all_goals first | exact aus_ne_nochNicht _ _ | simp
  cases hs : Datum.lt s ⟨2025, 1, 1⟩ <;> cases hbau : a.bauart <;> cases hf : a.fest <;>
    simp [grenze, hb, h1, h4, h5, h6, hi, hs, hbau, hf, hz2, hz3, beginnBestehend]

example : grenze ⟨2024, 12, 31⟩ (muster 5001 ⟨2015, 1, 1⟩ .sonstige .erdgas) .nox = .nochNicht :=
  (bestehend_gross_beginn _ _ _ (by decide) (by decide) (by decide) (by decide) rfl).2 (by decide)

/-- Unter 1 MW und ab 50 MW sowie vor dem 26. Jänner 2019 sagt § 18a nichts. -/
theorem ausserhalb (s : Datum) (a : Anlage) (q : Stoff)
    (h : Datum.lt s giltAb = true ∨ a.leistungKw < 1000 ∨ 50000 ≤ a.leistungKw) : grenze s a q = .nichtErfasst := by
  rcases h with h | h | h <;> simp [grenze, h]

example : grenze ⟨2026, 1, 1⟩ (muster 999 ⟨2020, 1, 1⟩ .sonstige .erdgas) .nox = .nichtErfasst :=
  ausserhalb _ _ _ (.inr (.inl (by decide)))
example : grenze ⟨2026, 1, 1⟩ (muster 50000 ⟨2020, 1, 1⟩ .sonstige .erdgas) .nox = .nichtErfasst := by decide
example : grenze ⟨2026, 1, 1⟩ (muster 49999 ⟨2020, 1, 1⟩ .sonstige .erdgas) .nox = .hoechstens 100 := by decide
example : grenze ⟨2019, 1, 25⟩ (muster 2000 ⟨2019, 1, 1⟩ .sonstige .erdgas) .nox = .nichtErfasst := by decide

/-- Neue Anlagen: die Größenstufen bei Staub aus Biomasse (50, 30, 20 mg) und bei NOx (500, 300 mg). -/
theorem neu_stufen :
    let a := fun kw => muster kw ⟨2020, 1, 1⟩ .sonstige .festeBiomasse
    let s : Datum := ⟨2026, 6, 1⟩
    grenze s (a 5000) .staub = .hoechstens 50 ∧ grenze s (a 5001) .staub = .hoechstens 30 ∧
    grenze s (a 20000) .staub = .hoechstens 30 ∧ grenze s (a 20001) .staub = .hoechstens 20 ∧
    grenze s (a 5000) .nox = .hoechstens 500 ∧ grenze s (a 5001) .nox = .hoechstens 300 := by decide

/-- Die Inbetriebnahme am 19. Dezember 2018 macht die Anlage bestehend, am 20. Dezember neu. -/
theorem neu_stichtag :
    grenze ⟨2026, 1, 1⟩ (muster 2000 ⟨2018, 12, 19⟩ .sonstige .erdgas) .nox = .nochNicht ∧
    grenze ⟨2026, 1, 1⟩ (muster 2000 ⟨2018, 12, 20⟩ .sonstige .erdgas) .nox = .hoechstens 100 := by decide

/-- Die Fußnoten der Z 4: 400 und 200 mg für Koksofengas in der Stahlindustrie ergeben `offen`, außerhalb 400; Stroh in Z 1 300 mg,
reine Holzbiomasse keinen SO2-Wert. -/
theorem fussnoten_faelle :
    let s : Datum := ⟨2030, 6, 1⟩
    grenze s { muster 2000 ⟨2020, 1, 1⟩ .sonstige .andereGase with koksofengas := true, eisenStahl := true } .so2 = .offen ∧
    grenze s { muster 2000 ⟨2020, 1, 1⟩ .sonstige .andereGase with koksofengas := true } .so2 = .hoechstens 400 ∧
    grenze s { muster 2000 ⟨2015, 1, 1⟩ .sonstige .festeBiomasse with stroh := true } .so2 = .hoechstens 300 ∧
    grenze s { muster 2000 ⟨2015, 1, 1⟩ .sonstige .festeBiomasse with nurHolz := true } .so2 = .keine := by decide

/-- Motoren: Ein alter Dieselmotor mit 2 MW hat zwei NOx-Werte (1 850 und 250): `offen`. Mit 6 MW gilt für Gasöl 1 850 und für andere
flüssige Brennstoffe stehen 1 850 und 225 nebeneinander. Ein neuerer Motor hat 250 bis 5 MW. -/
theorem motoren_faelle :
    let s : Datum := ⟨2030, 6, 1⟩
    let a := muster 2000 ⟨2015, 1, 1⟩ .dieselmotor .gasoel
    grenze s { a with bauVor2006 := true } .nox = .offen ∧ grenze s a .nox = .hoechstens 250 ∧
    grenze s { a with leistungKw := 6000 } .nox = .hoechstens 190 ∧
    grenze s { a with leistungKw := 6000, brennstoff := .andereFluessig } .nox = .hoechstens 225 ∧
    grenze s { a with leistungKw := 6000, bauVor2006 := true } .nox = .hoechstens 1850 ∧
    grenze s { a with leistungKw := 6000, brennstoff := .andereFluessig, bauVor2006 := true } .nox = .offen := by decide

/-- Zweistoffmotoren: Der Betrieb folgt aus dem Brennstoff (380 bei Gas, 1 850 bei flüssigem Brennstoff, Z 3). Neue Dieselmotoren in
isolierten Netzen vor 2025: über 20 MW 1 850, bei mehr als 1 200 U/min daneben 750, bis 1 200 U/min und bis 20 MW 1 300. -/
theorem zweistoff_und_isoliert :
    grenze ⟨2030, 6, 1⟩ (muster 8000 ⟨2015, 1, 1⟩ .zweistoffmotor .erdgas) .nox = .hoechstens 380 ∧
    grenze ⟨2030, 6, 1⟩ (muster 8000 ⟨2015, 1, 1⟩ .zweistoffmotor .gasoel) .nox = .hoechstens 1850 ∧
    grenze ⟨2024, 6, 1⟩ { muster 25000 ⟨2020, 1, 1⟩ .dieselmotor .gasoel with isoliertesNetz := true, drehzahl := 750 } .nox
      = .hoechstens 1850 ∧
    grenze ⟨2024, 6, 1⟩ { muster 25000 ⟨2020, 1, 1⟩ .dieselmotor .gasoel with isoliertesNetz := true, drehzahl := 1500 } .nox = .offen ∧
    grenze ⟨2024, 6, 1⟩ { muster 8000 ⟨2020, 1, 1⟩ .dieselmotor .gasoel with isoliertesNetz := true, drehzahl := 1200 } .nox
      = .hoechstens 1300 := by decide

/-- Die Drehzahlgrenze der Z 5 (Lesart im Kopf): Bis einschließlich 1 200 U/min gelten 1 300 (Fußnote 4, isoliertes Netz vor 2025) und 225
(Fußnote 6, andere flüssige Brennstoffe), darüber 750 und der Tabellenwert 190. -/
theorem drehzahl_grenze :
    let iso := fun n => { muster 8000 ⟨2020, 1, 1⟩ .dieselmotor .gasoel with isoliertesNetz := true, drehzahl := n }
    let oel := fun n => { muster 8000 ⟨2020, 1, 1⟩ .dieselmotor .andereFluessig with drehzahl := n }
    grenze ⟨2024, 6, 1⟩ (iso 750) .nox = .hoechstens 1300 ∧ grenze ⟨2024, 6, 1⟩ (iso 1200) .nox = .hoechstens 1300 ∧
    grenze ⟨2024, 6, 1⟩ (iso 1201) .nox = .hoechstens 750 ∧
    grenze ⟨2026, 6, 1⟩ (oel 750) .nox = .hoechstens 225 ∧ grenze ⟨2026, 6, 1⟩ (oel 1200) .nox = .hoechstens 225 ∧
    grenze ⟨2026, 6, 1⟩ (oel 1201) .nox = .hoechstens 190 := by decide

/-- Für feste Brennstoffe in Motoren haben die Tabellen keine Spalte. -/
theorem motor_fest_offen : grenze ⟨2030, 6, 1⟩ (muster 2000 ⟨2020, 1, 1⟩ .dieselmotor .festeBiomasse) .nox = .offen := by decide

/-- Gasturbinen haben NOx-Werte nur über 70 % Last. -/
theorem turbine_last :
    let s : Datum := ⟨2026, 6, 1⟩
    let a := muster 8000 ⟨2020, 1, 1⟩ .gasturbine .erdgas
    grenze s { a with lastProzent := 71 } .nox = .hoechstens 50 ∧ grenze s { a with lastProzent := 70 } .nox = .keine := by decide

/-- Die Fußnoten ‚bis 01.01.2025‘ in isolierten Netzen: davor 700 mg SO2, am Tag selbst offen, danach 350. -/
theorem isoliert_bis2025 :
    let a := { muster 2000 ⟨2020, 1, 1⟩ .sonstige .andereFluessig with isoliertesNetz := true }
    grenze ⟨2024, 12, 31⟩ a .so2 = .hoechstens 700 ∧ grenze ⟨2025, 1, 1⟩ a .so2 = .offen ∧
    grenze ⟨2025, 1, 2⟩ a .so2 = .hoechstens 350 := by decide

/-- Hält ein Messwert jeden einzelnen Grenzwert ein, hält er den gewichteten ein (die Gegenrichtung ist `misch_darueber`). -/
theorem misch_zwischen (l : List (Nat × Nat)) (m : Nat) :
    (∀ p ∈ l, m ≤ p.1) → m * summeLeistung l ≤ gewichtet l := by
  intro h
  induction l with
  | nil => simp [summeLeistung, gewichtet]
  | cons p rest ih =>
    have ih' := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have hp : m * p.2 ≤ p.1 * p.2 := Nat.mul_le_mul_right _ (h p (List.mem_cons_self ..))
    simp only [summeLeistung, gewichtet, List.map_cons, List.sum_cons, Nat.mul_add] at ih' ⊢
    omega

example : mischEingehalten [(200, 3000), (100, 1000)] 175 = some true ∧ mischEingehalten [(200, 3000), (100, 1000)] 176 = some false ∧
    mischEingehalten [] 1 = none := by decide
example : 100 * summeLeistung [(200, 3000), (100, 1000)] ≤ gewichtet [(200, 3000), (100, 1000)] :=
  misch_zwischen _ _ (by simp)

/-- Über jedem Einzelwert ist der gemischte Wert überschritten, sobald überhaupt Leistung besteht. -/
theorem misch_darueber (l : List (Nat × Nat)) (m : Nat) (h : ∀ p ∈ l, p.1 < m) (hl : summeLeistung l ≠ 0) :
    mischEingehalten l m = some false := by
  have key : ∀ l : List (Nat × Nat), (∀ p ∈ l, p.1 < m) → gewichtet l + summeLeistung l ≤ m * summeLeistung l := by
    intro l
    induction l with
    | nil => simp [summeLeistung, gewichtet]
    | cons p rest ih =>
      intro h
      have ih' := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
      have hp : (p.1 + 1) * p.2 ≤ m * p.2 := Nat.mul_le_mul_right _ (h p (List.mem_cons_self ..))
      simp only [summeLeistung, gewichtet, List.map_cons, List.sum_cons, Nat.mul_add, Nat.add_mul, Nat.one_mul] at ih' hp ⊢
      omega
  have := key l h
  have hn : ¬ m * summeLeistung l ≤ gewichtet l := by omega
  simp [mischEingehalten, hl, hn]

example : mischEingehalten [(200, 3000), (100, 1000)] 201 = some false := misch_darueber _ _ (by simp) (by decide)

/-- Seit dem 13. Juli 2022 ist für neuere Anlagen mit wenigen Stunden offen, ob sie befreit sind; bestehende sind es. -/
theorem abs4_neu_offen (s : Datum) (a : Anlage) (j : List Nat) (hj : wenigStunden j = some true)
    (h1 : Datum.lt s giltAb = false) (h2 : Datum.lt s abs4Neu = false) (h3 : 1000 ≤ a.leistungKw) (h4 : a.leistungKw < 50000) :
    befreit s a j = (if a.bestehend then .ja else .offen) := by
  have h5 : ¬ a.leistungKw < 1000 := by omega
  have h6 : ¬ 50000 ≤ a.leistungKw := by omega
  simp [befreit, h1, h2, h5, h6, hj]

example : befreit ⟨2026, 1, 1⟩ (muster 2000 ⟨2020, 1, 1⟩ .sonstige .erdgas) [500, 500, 500, 500, 500] = .offen :=
  abs4_neu_offen _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)
example : befreit ⟨2026, 1, 1⟩ (muster 500 ⟨2010, 1, 1⟩ .sonstige .erdgas) [0, 0, 0, 0, 0] = .offen ∧
    befreit ⟨2026, 1, 1⟩ (muster 50000 ⟨2010, 1, 1⟩ .sonstige .erdgas) [0, 0, 0, 0, 0] = .offen := by decide
example : befreit ⟨2026, 1, 1⟩ (muster 2000 ⟨2010, 1, 1⟩ .sonstige .erdgas) [0, 0, 0, 0, 2501] = .nein ∧
    befreit ⟨2026, 1, 1⟩ (muster 2000 ⟨2010, 1, 1⟩ .sonstige .erdgas) [0, 0, 0, 0, 2500] = .ja := by decide

/-- Der Staubwert des Abs 4 Satz 2 für feste Brennstoffe. -/
theorem abs4_staub :
    staubTrotzBefreiung (muster 2000 ⟨2018, 12, 19⟩ .sonstige .festeBiomasse) = some 200 ∧
    staubTrotzBefreiung (muster 2000 ⟨2018, 12, 20⟩ .sonstige .andereFeste) = some 100 ∧
    staubTrotzBefreiung (muster 2000 ⟨2018, 12, 19⟩ .sonstige .erdgas) = none := by decide

/-- Die Ausnahme der Fußnote (3) bleibt auch bei erfüllten Voraussetzungen Ermessen. -/
theorem z5_stunden_ermessen :
    let a := muster 2000 ⟨2020, 1, 1⟩ .dieselmotor .gasoel
    z5Motorstunden a 500 true .offen = .offen ∧ z5Motorstunden a 1501 true .ja = .nein ∧ z5Motorstunden a 499 true .ja = .nein ∧
    z5Motorstunden a 1500 false .ja = .nein := by decide

end AustrianLawLean.WHLKG.Mittelgross
