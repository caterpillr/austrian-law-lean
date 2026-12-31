import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# G-VBG 2012 Tirol: Überstundenzuschlagspauschale für Ärztinnen und Ärzte (§ 135)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung zum
31. Dezember 2026, gelesen am 30. Dezember 2026. Fassung: § 135 (`LTI40045392`, seit 1. Jänner 2021), § 115 (`LTI40053716`, seit 1. Jänner
2026; die Fassung 2021 bis 2025, `LTI40045385`, verlangt in lit b dieselben Fälle, nennt aber die Überführung nach § 160).
Nach § 158 ist in der geltenden Fassung das Optionsrecht geregelt, die Überführung in § 159; das Modell liest den Verweis als
Teil der Eingabe `fall115`.

**§ 115 G-VBG** (`LTI40053716`): § 135 steht im 8. Abschnitt. Dieser gilt für Angehörige eines Gesundheits- oder Sozialbetreuungsberufes an
einer Krankenanstalt oder in einem Altenwohn- oder Pflegeheim, „dessen Dienstverhältnis nach dem 31. Dezember 2019
begründet oder nach § 158 übergeführt wurde oder der nach § 45a das Entlohnungssystem gewechselt hat“. Das ist die Eingabe
`fall115`; wer früher begonnen und nicht optiert oder gewechselt hat, fällt nicht darunter.

**§ 135 Abs 1 G-VBG:** Dem Vertragsbediensteten, der Arzt im Sinn des Ärztegesetzes 1998 ist und an einer Krankenanstalt
verwendet wird, „ist auf sein Ansuchen eine Überstundenzuschlagspauschale zu gewähren, wenn er bereit und geeignet ist, im
Kalendermonat mindestens zwei Bereitschaften mit einer Dauer von jeweils mindestens 16 Stunden oder Überstunden in
erheblichem Ausmaß über die Monatsdienstzeit (§ 22 Abs. 7) hinaus zu leisten.“

**§ 135 Abs 2:** „mit dem Ablauf des Kalendermonats zu beenden, in dem eine der Voraussetzungen für die Gewährung nach
Abs. 1 nicht mehr vorliegt.“

**§ 135 Abs 3:** „zwölfmal jährlich zu gewähren“, für die Modellfunktion AA 15,7 v. H., AM 20,94 v. H. und FAA, FA, OA, LOA
und GOA 34,02 v. H. „des Monatsentgelts eines Vertragsbediensteten des Entlohnungsschemas Gesundheit und
Sozialbetreuung, Entlohnungsklasse 12, Entlohnungsstufe 9.“

**§ 135 Abs 4:** „im aliquoten Ausmaß seiner Beschäftigung.“

**§ 135 Abs 5:** Ein Urlaub mit fortlaufendem Monatsentgelt oder ein Dienstunfall berühren den Anspruch nicht. „Ist der
Vertragsbedienstete aus einem anderen Grund länger als einen Monat vom Dienst abwesend, so ruht die
Überstundenzuschlagspauschale vom Tag nach dem Ablauf dieses Monats bis zum letzten Tag der Abwesenheit vom Dienst.“

**§ 135 Abs 6:** Alternativberechnung je Kalendervierteljahr; ein Überschuss ist auszuzahlen. „Das Ansuchen ist spätestens
bis zum Ende des zweiten auf das Kalendervierteljahr folgenden Monats zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 30. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG § 135‘ bei VwGH und Justiz, ‚GVBG Tir 2012 § 135‘ beim LVwG)
gesucht: keine Treffer. Die Entscheidungstexte sind nicht durchsucht.

## Lesarten

* **Monatsentgelt der Bemessung:** Die Höhe des Monatsentgelts Entlohnungsklasse 12, Stufe 9, ist eine Eingabe (Anlage zum
  Gesetz, jährlich neu). Die Teile eines Cents werden nicht gerundet.
* **Monatsfrist (Abs 5):** Das Gesetz sagt nicht, ob der Monat am Tag vor dem gleichbezeichneten Tag des Folgemonats oder an
  diesem abläuft. An dem Tag, an dem die beiden Zählweisen verschieden ausgehen, ist das Ergebnis `offen`. Ruhen beginnt am
  Tag **nach** dem Ablauf.
* **Ansuchensfrist (Abs 6):** eine Frist des Zivilrechts; an Samstagen, Sonn- und Feiertagen rückt das Ende
  (`Grundlagen.MaterielleFrist.inFrist`, § 903 ABGB; dass er hier gilt, ist eine Anwendung).

## Geltungsbeginn

Die Funktionen rechnen die Fassung ab 1. Jänner 2021 (`LTI40045392`); davor regelte § 135 die Rufbereitschaftsentschädigung
(`LTI40041637`, in den Funktionen `none`).

## Befunde

* **Die Pauschale ist ein Anspruch, kein Ermessen („ist … zu gewähren“), wenn Ansuchen, Beruf, Verwendung, Bereitschaft
  und ein Fall des § 115 lit b zusammenkommen (`tirgvbg_anspruch_gdw`).**
* **Nach der Alternativberechnung bleibt insgesamt der höhere der beiden Beträge: Nachgezahlt wird nur ein Überschuss,
  zurückverlangt wird nichts (`alternative_nie_weniger`).**

## Nicht modelliert

* @nicht-modelliert 20000488/p135/abs3/satz1: Die Pauschale ist eine Nebengebühr (Folgen in § 52 nicht gerechnet).
* Die Bewertung der Stunden nach § 119 Abs 3 bei der Alternativberechnung ist in `bisher`/`alternativ` enthalten.
-/

-- Modultabelle: § 135 G-VBG 2012 (Tirol): Überstundenzuschlagspauschale | `tirgvbg_anspruch_gdw`, `alternative_nie_weniger`

namespace AustrianLawLean.TirGVBG.Ueberstundenpauschale

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ab 1. Jänner 2021 rechnet das Modell. -/
def giltAbTag : Datum := ⟨2021, 1, 1⟩

/-- Ab diesem Tag rechnet das Modell. -/
def giltAb (tag : Datum) : Bool := Datum.le giltAbTag tag

/-- § 135 Abs 1: Anspruch auf die Pauschale. `bereitschaften`: Zahl der Bereitschaften von mindestens 16 Stunden, die die
    Person im Kalendermonat zu leisten bereit und geeignet ist; `ueberstunden`: bereit und geeignet zu Überstunden in
    erheblichem Ausmaß (Wertung). `fall115`: Dienstverhältnis nach dem 31. Dezember 2019 begründet, nach § 158 übergeführt oder
    Wechsel nach § 45a (§ 115 lit b).
    @key 20000488/p135/abs1 -/
def anspruch (tag : Datum) (ansuchen arztKrankenanstalt fall115 : Bool) (bereitschaften : Nat) (ueberstunden : Wertung) :
    Option Wertung :=
  if !giltAb tag then none
  else some (und (ofBool ansuchen) (und (ofBool (arztKrankenanstalt && fall115))
    (oder (ofBool (decide (2 ≤ bereitschaften))) ueberstunden)))

/-- § 135 Abs 2: der letzte Tag, für den die Pauschale gewährt bleibt, wenn eine Voraussetzung am Tag `wegfall` nicht mehr
    vorliegt: der Monatsletzte. -/
def letzterTag (wegfall : Datum) : Option Datum :=
  if !giltAb wegfall then none
  else some ⟨wegfall.jahr, wegfall.monat, Datum.tageImMonat wegfall.jahr wegfall.monat⟩

/-- § 135 Abs 2, zum Beispiel: Wegfall am 3. Februar 2028 beendet mit dem 29. Februar.
    @key 20000488/p135/abs2 -/
theorem beendet_mit_monatsende : letzterTag ⟨2028, 2, 3⟩ = some ⟨2028, 2, 29⟩ := by decide +kernel

/-- Modellfunktion nach § 135 Abs 3. -/
inductive Funktion where
  /-- lit a: AA. -/
  | aa
  /-- lit b: AM. -/
  | am
  /-- lit c: FAA, FA, OA, LOA und GOA. -/
  | facharztUndHoeher
  deriving DecidableEq, Repr

/-- § 135 Abs 3: der Hundertsatz in Hundertstel Prozent. -/
def satz : Funktion → Nat
  | .aa => 1570
  | .am => 2094
  | .facharztUndHoeher => 3402

/-- § 135 Abs 3 und 4: die Pauschale eines Monats in Cent; `basis` ist das Monatsentgelt Entlohnungsklasse 12, Stufe 9,
    `ausmass` das Beschäftigungsausmaß in Hundertstel Prozent (höchstens 10000). Mehr als Vollbeschäftigung: `none`.
    @key 20000488/p135/abs3/satz2
    @key 20000488/p135/abs3/lita
    @key 20000488/p135/abs3/litb
    @key 20000488/p135/abs3/litc
    @key 20000488/p135/abs3/s1
    @key 20000488/p135/abs4 -/
def pauschale (tag : Datum) (f : Funktion) (basis ausmass : Nat) : Option Rat :=
  if !giltAb tag || decide (10000 < ausmass) then none
  else some (((basis : Rat) * (satz f : Rat) / 10000) * (ausmass : Rat) / 10000)

/-- § 135 Abs 5: ob die Pauschale am Tag `tag` ruht, wenn die Abwesenheit am `beginn` anfängt und am `letzter` Tag endet.
    `urlaubMitEntgeltOderDienstunfall`: Urlaub, während dessen das Monatsentgelt
    weiter gebührt, oder Dienstunfall; dann ruht nichts (ein Karenzurlaub gehört nicht dazu). Außerhalb der Abwesenheit ruht
    nichts.
    @key 20000488/p135/abs5 -/
def ruht (urlaubMitEntgeltOderDienstunfall : Bool) (beginn letzter tag : Datum) : Option Wertung :=
  if !giltAb beginn then none
  else if urlaubMitEntgeltOderDienstunfall then some .nein
  else
    let spaet := beginn.plusMonate 1
    -- Fehlt der gleichbezeichnete Tag, endet die Frist am Monatsletzten (§ 902 Abs 2 ABGB).
    let frueh := if spaet.tag < beginn.tag then spaet else Datum.vortag spaet
    let lesart (ablauf : Datum) : Bool := Datum.lt ablauf letzter && Datum.lt ablauf tag && Datum.le tag letzter
    let a := lesart frueh
    let b := lesart spaet
    some (if a == b then ofBool a else .offen)

/-- § 135 Abs 6 Satz 3: das Fristende für das Ansuchen um die Alternativberechnung des Quartals `quartal` des Jahres `jahr`:
    der letzte Tag des zweiten auf das Kalendervierteljahr folgenden Monats. -/
def ansuchenBis (jahr quartal : Nat) : Option Datum :=
  match quartal with
  | 1 => some ⟨jahr, 5, 31⟩
  | 2 => some ⟨jahr, 8, 31⟩
  | 3 => some ⟨jahr, 11, 30⟩
  | 4 => some ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩
  | _ => none

/-- § 135 Abs 6 Satz 3: Ist ein Ansuchen am Tag `tag` rechtzeitig? Vor dem 1. Jänner 2021 (Quartal) `none`.
    @key 20000488/p135/abs6/satz3 -/
def ansuchenRechtzeitig (jahr quartal : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2021 then none
  else (ansuchenBis jahr quartal).map (fun e => MaterielleFrist.inFrist (argKalender .offen) e tag)

/-- § 135 Abs 6 Sätze 1 und 2: die Nachzahlung in Cent: der Überschuss der Alternativberechnung `alternativ` über die bisherige
    Vergütung `bisher`, sonst nichts.
    @key 20000488/p135/abs6/satz1
    @key 20000488/p135/abs6/satz2 -/
def nachzahlung (bisher alternativ : Nat) : Nat := alternativ - bisher

/-! ## Sätze -/

/-- Anspruch besteht genau dann sicher, wenn Ansuchen, ärztliche Verwendung an einer Krankenanstalt und die Bereitschaft
    (zwei Dienste von 16 Stunden oder sicher erhebliche Überstunden) und ein Fall des § 115 lit b zusammentreffen. -/
theorem tirgvbg_anspruch_gdw (tag : Datum) (h : giltAb tag = true) (an arzt f : Bool) (n : Nat) (u : Wertung) :
    anspruch tag an arzt f n u = some .ja ↔ an = true ∧ arzt = true ∧ f = true ∧ (2 ≤ n ∨ u = .ja) := by
  unfold anspruch
  rcases Nat.lt_or_ge n 2 with hn | hn
  · have h2 : decide (2 ≤ n) = false := by simp; omega
    cases an <;> cases arzt <;> cases f <;> cases u <;> simp [h, h2, und, oder, ofBool] <;> omega
  · have h2 : decide (2 ≤ n) = true := by simpa
    cases an <;> cases arzt <;> cases f <;> cases u <;> simp [h, hn, und, oder, ofBool]

example : anspruch ⟨2027, 3, 1⟩ true true true 2 .nein = some .ja ∧ anspruch ⟨2027, 3, 1⟩ true true true 1 .nein = some .nein ∧
    anspruch ⟨2027, 3, 1⟩ true true true 1 .offen = some .offen ∧ anspruch ⟨2027, 3, 1⟩ true true true 0 .ja = some .ja ∧
    anspruch ⟨2027, 3, 1⟩ false true true 2 .ja = some .nein ∧ anspruch ⟨2027, 3, 1⟩ true true false 2 .ja = some .nein ∧
    anspruch ⟨2020, 12, 31⟩ true true true 2 .ja = none := by
  decide +kernel

/-- Die Hundertsätze steigen mit der Modellfunktion (AA, AM, FAA und höher). -/
theorem tirgvbg_hoehe_monoton : satz .aa < satz .am ∧ satz .am < satz .facharztUndHoeher := by decide

example : pauschale ⟨2027, 1, 1⟩ .aa 500000 10000 = some 78500 ∧
    pauschale ⟨2027, 1, 1⟩ .facharztUndHoeher 500000 5000 = some 85050 ∧
    pauschale ⟨2027, 1, 1⟩ .am 500000 10001 = none ∧ pauschale ⟨2020, 6, 1⟩ .am 500000 10000 = none := by decide +kernel

/-- Nach der Alternativberechnung hat man insgesamt das Höhere der beiden Beträge: bisher Bezogenes wird nicht
    zurückverlangt, ein Überschuss wird nachgezahlt. -/
theorem alternative_nie_weniger (b a : Nat) : b + nachzahlung b a = max b a := by
  unfold nachzahlung
  omega

example : nachzahlung 100 130 = 30 ∧ nachzahlung 130 100 = 0 := by decide

/-- Abwesenheit ab 1. März 2027 bis 31. Mai: Am 31. März ruht noch nichts, am 1. April ist es offen, ab dem 2. April ruht sie,
    nach dem Ende nicht mehr. -/
example : ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 4, 2⟩ = some .ja ∧
    ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 5, 31⟩ = some .ja ∧
    ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ = some .nein ∧
    ruht true ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 5, 1⟩ = some .nein ∧
    ruht false ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    ruht false ⟨2027, 1, 31⟩ ⟨2027, 5, 31⟩ ⟨2027, 2, 28⟩ = some .nein ∧
    ruht false ⟨2027, 1, 31⟩ ⟨2027, 5, 31⟩ ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

/-- Q4: bis zum letzten Februartag (29. Februar im Schaltjahr 2028; der 28. Februar 2027 ist ein Sonntag, bis 1. März). -/
example : ansuchenBis 2027 4 = some ⟨2028, 2, 29⟩ ∧ ansuchenRechtzeitig 2027 4 ⟨2028, 2, 29⟩ = some .ja ∧
    ansuchenRechtzeitig 2027 4 ⟨2028, 3, 1⟩ = some .nein ∧
    ansuchenRechtzeitig 2026 4 ⟨2027, 3, 1⟩ = some .ja ∧ ansuchenRechtzeitig 2026 4 ⟨2027, 3, 2⟩ = some .nein ∧
    ansuchenRechtzeitig 2027 1 ⟨2027, 5, 31⟩ = some .ja ∧ ansuchenRechtzeitig 2027 5 ⟨2027, 5, 31⟩ = none ∧
    ansuchenRechtzeitig 2020 4 ⟨2021, 1, 4⟩ = none := by decide +kernel

end AustrianLawLean.TirGVBG.Ueberstundenpauschale
