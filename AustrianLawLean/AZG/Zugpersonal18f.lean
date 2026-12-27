import AustrianLawLean.AZG.Nachtarbeit12a
import AustrianLawLean.AZG.OeffentlicherVerkehr18

/-!
# Bahn: grenzüberschreitendes Zugpersonal, Ruhezeiten, Pausen, Fahrzeit (§§ 18f bis 18k AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 18f (`NOR40101163`),
§ 18g (`NOR40101164`), § 18h (`NOR40101165`), § 18i (`NOR40101166`), § 18j (`NOR40101167`), § 18k (`NOR40101168`).
Der Unterabschnitt 5a gilt seit 16. Juli 2008 (§ 34 Abs 22); für frühere Tage geben die Funktionen keine Antwort.

Zitate:
* **§ 18f AZG:**
  * § 18f Abs 1 Satz 1: „Im Sinne dieses Bundesgesetzes ist“
  * § 18f Abs 1 Z 1: „Zugpersonal das Personal, das als Triebfahrzeugführer oder Zugbegleitpersonal an Bord eines Zuges beschäftigt wird;“
  * § 18f Abs 1 Z 2: „Triebfahrzeugführer jeder Arbeitnehmer, der für das Fahren eines Triebfahrzeuges verantwortlich ist;“
  * § 18f Abs 1 Z 3: „grenzüberschreitendes Zugpersonal jenes Zugpersonal, das mindestens eine Stunde seiner täglichen Arbeitszeit im interoperablen grenzüberschreitenden Verkehr gemäß Z 6 eingesetzt wird;“
  * § 18f Abs 1 Z 4: „eine auswärtige Ruhezeit eine tägliche Ruhezeit, die nicht am üblichen Wohnort des als Zugpersonal eingesetzten Arbeitnehmers genommen werden kann;“
  * § 18f Abs 1 Z 5 Satz 1: „Fahrzeit die Dauer der geplanten Tätigkeit, während der der Triebfahrzeugführer die Verantwortung für das Fahren des Triebfahrzeuges trägt, ausgenommen die Zeit, die für das Auf- und Abrüsten des Triebfahrzeuges eingeplant ist.“
  * § 18f Abs 1 Z 5 Satz 2: „Sie schließt jedoch geplante Unterbrechungen ein, in denen der Triebfahrzeugführer für das Fahren des Triebfahrzeuges verantwortlich bleibt;“
  * § 18f Abs 1 Z 6: „interoperabler grenzüberschreitender Verkehr ein grenzüberschreitender Verkehr, für den gemäß der Richtlinie 2001/14/EG, ABl. Nr. L 75 vom 15.03.2001, S. 29, mindestens zwei Sicherheitsbescheinigungen für das Eisenbahnunternehmen erforderlich sind.“
  * § 18f Abs 2 Satz 1: „Als interoperabler grenzüberschreitender Verkehr gemäß Abs. 1 Z 6 gilt jedoch nicht“
  * § 18f Abs 2 Z 1: „der grenzüberschreitende Personennah- und -regionalverkehr,“
  * § 18f Abs 2 Z 2: „der grenzüberschreitende Güterverkehr, welcher nicht mehr als 15 Kilometer über die Grenze hinausgeht,“
  * § 18f Abs 2 Z 3: „Zugbewegungen auf grenzüberschreitenden Strecken, die ihre Fahrt auf der Infrastruktur desselben Mitgliedstaats beginnen und beenden und die Infrastruktur eines anderen Mitgliedstaats nutzen, ohne dort anzuhalten (Korridorverkehr),“
  * § 18f Abs 2 Z 4: „der Verkehr zwischen den im Anhang der Richtlinie 2005/47/EG aufgeführten offiziellen Grenzbahnhöfen.“
* **§ 18g AZG:**
  * § 18g Abs 1 Satz 1: „Abweichend von § 12 Abs. 1 beträgt die tägliche Ruhezeit des grenzüberschreitenden Zugpersonals zwölf Stunden.“
  * § 18g Abs 1 Satz 2: „Sie kann in folgenden Fällen verkürzt werden:“
  * § 18g Abs 1 Z 1: „einmal pro Woche auf mindestens neun Stunden, wenn dafür eine entsprechende Verlängerung der nächsten täglichen Ruhezeit am Wohnort erfolgt;“
  * § 18g Abs 1 Z 2: „auf mindestens acht Stunden ohne Ausgleich, wenn es sich um eine auswärtige tägliche Ruhezeit handelt.“
  * § 18g Abs 1 Schlussteil Satz 1: „Eine verkürzte Ruhezeit gemäß Z 1 darf nicht zwischen zwei auswärtigen Ruhezeiten gemäß Z 2 festgelegt werden.“
  * § 18g Abs 1 Schlussteil Satz 2: „Auf eine auswärtige Ruhezeit hat jedenfalls eine tägliche Ruhezeit am Wohnort zu folgen.“
  * § 18g Abs 2: „Für das sonstige Zugpersonal und Arbeitnehmer nach § 18 Abs. 1 Z 1 lit. b ist § 18a anzuwenden.“
* **§ 18h AZG:**
  * § 18h Abs 1: „Auf das Zugpersonal ist § 11 nicht anzuwenden.“
  * § 18h Abs 2 Satz 1: „Die Arbeitszeit der Triebfahrzeugführer ist bei einer“
  * § 18h Abs 2 Z 1: „Gesamtdauer der Arbeitszeit von mehr als sechs Stunden durch eine Ruhepause von mindestens 30 Minuten,“
  * § 18h Abs 2 Z 2: „Gesamtdauer der Arbeitszeit von mehr als acht Stunden durch eine Ruhepause von mindestens 45 Minuten“
  * § 18h Abs 2 Schlussteil: „zu unterbrechen.“
  * § 18h Abs 3: „Beträgt die Gesamtdauer der Arbeitszeit des Zugbegleitpersonals mehr als sechs Stunden, ist sie durch eine Ruhepause von mindestens 30 Minuten zu unterbrechen.“
  * § 18h Abs 4: „Die zeitliche Lage und die Länge der Ruhepause müssen ausreichend sein, um eine effektive Erholung des Zugpersonals zu sichern.“
* **§ 18i AZG:**
  * § 18i Abs 1 Satz 1: „Die Fahrzeit eines Triebfahrzeugführers zwischen zwei Ruhezeiten darf neun Stunden nicht überschreiten.“
  * § 18i Abs 1 Satz 2: „Werden mindestens drei Stunden im Nachtzeitraum gemäß § 12a Abs. 1 gefahren, darf die Fahrzeit acht Stunden nicht überschreiten.“
  * § 18i Abs 2: „Innerhalb eines Zeitraumes von zwei aufeinander folgenden Wochen darf die Fahrzeit eines grenzüberschreitenden Triebfahrzeugführers 80 Stunden nicht überschreiten.“
* **§ 18j AZG:**
  * § 18j: „Für Zugpersonal, das nicht grenzüberschreitend eingesetzt wird, kann der Kollektivvertrag Abweichungen von den §§ 18h und 18i Abs. 1 vorsehen.“
* **§ 18k AZG:**
  * § 18k: „Aufzeichnungen über die Arbeitszeit des Zugpersonals gemäß § 26 sind für mindestens ein Jahr aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §18f‘ bis ‚§18k‘ je 0 Treffer.

## Spannungen

Keine eigenen. **Wortlautfragen.**
* § 18g Abs 1 Z 1 sagt nicht, um wie viel die nächste Ruhezeit am Wohnort zu verlängern ist. Gerechnet wird: um das, was zu zwölf
  Stunden gefehlt hat.

## Befunde

* **Befund:** Acht Stunden ohne Ausgleich gibt es nur auswärts; nach einer auswärtigen Ruhezeit muss eine am Wohnort folgen
  (`azg_ruhefolge`).
* **Befund:** Wer mindestens drei Stunden in der Nacht fährt, darf höchstens acht statt neun Stunden fahren (`azg_fahrzeit`).

**Annahmen:** Zeiten in Minuten. Die Ruhezeiten sind als Folge in zeitlicher Reihenfolge mit Kalenderwoche angegeben.

## Nicht modelliert

* Die Richtlinie 2005/47/EG (auch die Liste der Grenzbahnhöfe ist Eingabe). § 19a ARG verweist auf § 18f Abs 1 Z 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18f, 18g, 18h, 18i, 18j, 18k AZG | `azg_grenzueberschreitend`, `azg_ruhefolge`, `azg_bahn_pausen`, `azg_fahrzeit`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Zugpersonal18f

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

def inKraftTag : Datum := ⟨2008, 7, 16⟩

/-! ## § 18f: Begriffe -/

/-- § 18f Abs 1 Z 1 und 2: Zugpersonal ist, wer als Triebfahrzeugführer oder Zugbegleitung an Bord eines Zuges beschäftigt ist.
    @key p18f/abs1/satz1
    @key p18f/abs1/z1
    @key p18f/abs1/z2 -/
inductive Funktion where
  | triebfahrzeugfuehrer
  | zugbegleitung
  deriving DecidableEq, Repr

/-- Der Verkehr, in dem gefahren wird. -/
structure Verkehr where
  grenzueberschreitend : Bool
  zweiSicherheitsbescheinigungenNoetig : Bool
  personenNahOderRegional : Bool
  /-- Güterverkehr: Kilometer über die Grenze hinaus; `none` bei Personenverkehr. -/
  gueterKmUeberGrenze : Option Nat
  korridor : Bool
  zwischenOffiziellenGrenzbahnhoefen : Bool
  deriving Repr

/-- § 18f Abs 1 Z 6 und Abs 2: interoperabler grenzüberschreitender Verkehr.
    @key p18f/abs1/z6
    @key p18f/abs2/satz1
    @key p18f/abs2/z1
    @key p18f/abs2/z2
    @key p18f/abs2/z3
    @key p18f/abs2/z4 -/
def interoperabel (v : Verkehr) : Bool :=
  v.grenzueberschreitend && v.zweiSicherheitsbescheinigungenNoetig && !v.personenNahOderRegional
    && !(match v.gueterKmUeberGrenze with | some km => decide (km ≤ 15) | none => false)
    && !v.korridor && !v.zwischenOffiziellenGrenzbahnhoefen

/-- § 18f Abs 1 Z 3: Mindestens eine Stunde der täglichen Arbeitszeit in diesem Verkehr.
    @key p18f/abs1/z3 -/
def grenzueberschreitendesZugpersonal (v : Verkehr) (minutenTaeglichDarin : Nat) : Bool :=
  interoperabel v && decide (60 ≤ minutenTaeglichDarin)

/-- § 18f Abs 1 Z 4: Auswärtig ist eine tägliche Ruhezeit, die nicht am üblichen Wohnort genommen werden kann.
    @key p18f/abs1/z4 -/
def auswaertig (amUeblichenWohnortMoeglich : Bool) : Bool := !amUeblichenWohnortMoeglich

/-- § 18f Abs 1 Z 5: Fahrzeit: geplante Dauer der Verantwortung für das Fahren, samt Unterbrechungen, in denen die Verantwortung bleibt,
    ohne das Auf- und Abrüsten.
    @key p18f/abs1/z5/satz1
    @key p18f/abs1/z5/satz2 -/
def fahrzeit (verantwortungGeplant aufUndAbruestenDarin : Nat) : Nat := verantwortungGeplant - aufUndAbruestenDarin

/-! ## § 18g: Tägliche Ruhezeit -/

/-- Eine tägliche Ruhezeit. -/
structure Ruhezeit where
  minuten : Nat
  auswaerts : Bool
  /-- Kalenderwoche, für ‚einmal pro Woche‘. -/
  woche : Nat
  deriving DecidableEq, Repr

/-- § 18g Abs 1 Z 1: Ist die verkürzte Ruhezeit am Wohnort ausgeglichen? Die nächste Ruhezeit am Wohnort muss um das Fehlende länger
    sein. Keine weitere in der Folge: `offen`. -/
def ausgeglichen (r : Ruhezeit) (spaeter : List Ruhezeit) : Wertung :=
  match spaeter.find? (fun s => !s.auswaerts) with
  | some s => .ofBool (decide (720 + (720 - r.minuten) ≤ s.minuten))
  | none => .offen

/-- Eine verkürzte auswärtige Ruhezeit (Z 2). -/
def istAuswaertsVerkuerzt (r : Ruhezeit) : Bool := r.auswaerts && decide (r.minuten < 720)

/-- Prüft eine Ruhezeit mit der vorangehenden (`vor`), den schon verkürzten Wochen am Wohnort und dem Rest.
    Auswärts: mindestens acht Stunden, und eine Ruhezeit am Wohnort folgt (letzte in der Folge: `offen`). Am Wohnort: zwölf Stunden,
    sonst mindestens neun, einmal je Woche, ausgeglichen und nicht zwischen zwei verkürzten auswärtigen. -/
def einzelPruefung (vor : Option Ruhezeit) (verkuerzteWochen : List Nat) (r : Ruhezeit) (spaeter : List Ruhezeit) : Wertung :=
  if r.auswaerts then
    .und (.ofBool (decide (480 ≤ r.minuten)))
      (match spaeter.head? with | some s => .ofBool (!s.auswaerts) | none => .offen)
  else if 720 ≤ r.minuten then .ja
  else
    .und (.ofBool (decide (540 ≤ r.minuten) && !verkuerzteWochen.contains r.woche
      && !((vor.any istAuswaertsVerkuerzt) && (spaeter.head?.any istAuswaertsVerkuerzt))))
      (ausgeglichen r spaeter)

def folgePruefen : Option Ruhezeit → List Nat → List Ruhezeit → Wertung
  | _, _, [] => .ja
  | vor, wochen, r :: rest =>
    .und (einzelPruefung vor wochen r rest)
      (folgePruefen (some r) (if !r.auswaerts && decide (r.minuten < 720) then r.woche :: wochen else wochen) rest)

/-- § 18g Abs 1: Ist die Folge der Ruhezeiten des grenzüberschreitenden Zugpersonals zulässig? Vor dem 16. Juli 2008 `offen`.
    @key p18g/abs1/satz1
    @key p18g/abs1/satz2
    @key p18g/abs1/z1
    @key p18g/abs1/z2
    @key p18g/abs1/s1/satz1
    @key p18g/abs1/s1/satz2 -/
def ruhefolgeZulaessig (tag : Datum) (folge : List Ruhezeit) : Wertung :=
  if Datum.lt tag inKraftTag then .offen else folgePruefen none [] folge

/-- § 18g Abs 2: Für anderes Zugpersonal und sonstige fahrplangebundene Tätigkeiten gilt § 18a.
    @key p18g/abs2 -/
def ruheSonstiges (zAcht zSechs : OeffentlicherVerkehr18.Zulassung) (minuten verkuerzungUnterAchtInDerWoche : Nat) :
    OeffentlicherVerkehr18.Ruhe :=
  OeffentlicherVerkehr18.ruheNach18a .z1Bahn zAcht zSechs minuten verkuerzungUnterAchtInDerWoche

/-! ## § 18j: Abweichung durch Kollektivvertrag -/

/-- § 18j: Nur für nicht grenzüberschreitend eingesetztes Zugpersonal kann der Kollektivvertrag von §§ 18h und 18i Abs 1 abweichen.
    @key p18j/t1 -/
def kvKannAbweichen (grenzueberschreitendEingesetzt : Bool) : Bool := !grenzueberschreitendEingesetzt

/-! ## § 18h: Ruhepausen -/

/-- § 18h Abs 1 bis 3: Mindestpause in Minuten (§ 11 gilt nicht).
    @key p18h/abs1
    @key p18h/abs2/satz1
    @key p18h/abs2/z1
    @key p18h/abs2/z2
    @key p18h/abs2/s1
    @key p18h/abs3 -/
def mindestpause : Funktion → Nat → Nat
  | .triebfahrzeugfuehrer, a => if 480 < a then 45 else if 360 < a then 30 else 0
  | .zugbegleitung, a => if 360 < a then 30 else 0

/-- § 18h Abs 4: Länge und Lage müssen eine wirksame Erholung sichern. Weicht für nicht grenzüberschreitend eingesetztes Zugpersonal der
    Kollektivvertrag ab (§ 18j), ist es `offen`.
    @key p18h/abs4 -/
def pauseGenuegt (grenzueberschreitendEingesetzt kvWeichtAb : Bool) (f : Funktion) (arbeitszeit pause : Nat) (erholsam : Wertung) :
    Wertung :=
  if kvKannAbweichen grenzueberschreitendEingesetzt && kvWeichtAb then .offen
  else if mindestpause f arbeitszeit = 0 then .ja else .und (.ofBool (decide (mindestpause f arbeitszeit ≤ pause))) erholsam

/-! ## § 18i: Fahrzeit -/

/-- Fahrzeit in der Nacht (22 bis 5 Uhr) aus Fahrtabschnitten `(Beginn in Minuten ab Mitternacht, Dauer)`. -/
def nachtfahrMinuten (fahrten : List (Nat × Nat)) : Nat :=
  fahrten.foldl (fun s f => s + Nachtarbeit12a.minutenInDerNacht f.1 f.2) 0

/-- § 18i Abs 1: Höchste Fahrzeit zwischen zwei Ruhezeiten.
    @key p18i/abs1/satz1
    @key p18i/abs1/satz2 -/
def fahrzeitHoechstens (fahrten : List (Nat × Nat)) : Nat := if 180 ≤ nachtfahrMinuten fahrten then 480 else 540

/-- § 18i Abs 1: Ist die Fahrzeit zulässig? Weicht für nicht grenzüberschreitend eingesetztes Zugpersonal der Kollektivvertrag ab (§ 18j),
    ist es `offen`. -/
def fahrzeitZulaessig (grenzueberschreitendEingesetzt kvWeichtAb : Bool) (fahrten : List (Nat × Nat)) : Wertung :=
  if kvKannAbweichen grenzueberschreitendEingesetzt && kvWeichtAb then .offen
  else .ofBool (decide (fahrten.foldl (fun s f => s + f.2) 0 ≤ fahrzeitHoechstens fahrten))

/-- § 18i Abs 2: Grenzüberschreitend höchstens 80 Stunden in zwei aufeinanderfolgenden Wochen.
    @key p18i/abs2 -/
def zweiWochenFahrzeit (woche1 woche2 : Nat) : Bool := decide (woche1 + woche2 ≤ 4800)

/-! ## § 18k -/

/-- § 18k: Aufzeichnungen mindestens ein Jahr aufbewahren.
    @key p18k/t1 -/
def nochAufzubewahren (stand heute : Datum) : Bool := Datum.le heute (Datum.plusJahre stand 1)

/-! ## Sätze -/

def personenFern : Verkehr := ⟨true, true, false, none, false, false⟩

/-- **Satz:** Eine Stunde, zwei Bescheinigungen und keine Ausnahme. -/
theorem azg_grenzueberschreitend :
    grenzueberschreitendesZugpersonal personenFern 60 = true ∧ grenzueberschreitendesZugpersonal personenFern 59 = false ∧
    interoperabel { personenFern with zweiSicherheitsbescheinigungenNoetig := false } = false ∧
    interoperabel { personenFern with personenNahOderRegional := true } = false ∧
    interoperabel { personenFern with gueterKmUeberGrenze := some 15 } = false ∧
    interoperabel { personenFern with gueterKmUeberGrenze := some 16 } = true ∧
    interoperabel { personenFern with korridor := true } = false ∧
    interoperabel { personenFern with zwischenOffiziellenGrenzbahnhoefen := true } = false ∧
    auswaertig false = true ∧ fahrzeit 600 30 = 570 := by
  decide

/-- **Satz:** Die Folge der Ruhezeiten: einmal neun Stunden am Wohnort mit Ausgleich, nie zwischen zwei auswärtigen. -/
theorem azg_ruhefolge :
    let h (m w : Nat) : Ruhezeit := ⟨m, false, w⟩
    let a (m w : Nat) : Ruhezeit := ⟨m, true, w⟩
    let t : Datum := ⟨2027, 1, 1⟩
    ruhefolgeZulaessig t [h 540 1, h 900 1] = .ja ∧ ruhefolgeZulaessig t [h 540 1, h 899 1] = .nein ∧
    ruhefolgeZulaessig t [h 539 1, h 1000 1] = .nein ∧ ruhefolgeZulaessig t [h 660 1, h 780 1, h 660 1, h 780 1] = .nein ∧
    ruhefolgeZulaessig t [h 660 1, h 780 1, h 660 2, h 780 2] = .ja ∧ ruhefolgeZulaessig t [h 660 1] = .offen ∧
    ruhefolgeZulaessig t [a 480 1, h 720 1] = .ja ∧ ruhefolgeZulaessig t [a 479 1, h 720 1] = .nein ∧
    ruhefolgeZulaessig t [a 480 1, a 720 1, h 720 1] = .nein ∧ ruhefolgeZulaessig t [a 480 1] = .offen ∧
    ruhefolgeZulaessig t [a 480 1, h 660 1, a 480 1, h 780 1] = .nein ∧
    ruhefolgeZulaessig t [h 720 1, h 660 1, a 480 1, h 780 1] = .ja ∧ ruhefolgeZulaessig ⟨2008, 7, 15⟩ [h 720 1] = .offen := by
  decide +kernel

/-- **Satz:** Pausen: mehr als sechs Stunden 30 Minuten, Lokführer über acht Stunden 45; Abweichung nur national. -/
theorem azg_bahn_pausen :
    mindestpause .triebfahrzeugfuehrer 360 = 0 ∧ mindestpause .triebfahrzeugfuehrer 361 = 30 ∧
    mindestpause .triebfahrzeugfuehrer 480 = 30 ∧ mindestpause .triebfahrzeugfuehrer 481 = 45 ∧
    mindestpause .zugbegleitung 600 = 30 ∧ pauseGenuegt true false .triebfahrzeugfuehrer 500 45 .ja = .ja ∧
    pauseGenuegt true false .triebfahrzeugfuehrer 500 44 .ja = .nein ∧ pauseGenuegt true false .zugbegleitung 500 30 .nein = .nein ∧
    pauseGenuegt true false .zugbegleitung 360 0 .nein = .ja ∧ kvKannAbweichen false = true ∧ kvKannAbweichen true = false ∧
    nochAufzubewahren ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = true ∧ nochAufzubewahren ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = false := by
  decide +kernel

/-- **Satz:** Neun Stunden Fahrzeit, acht bei drei Nachtstunden; 80 Stunden in zwei Wochen. -/
theorem azg_fahrzeit :
    fahrzeitZulaessig true false [(480, 540)] = .ja ∧ fahrzeitZulaessig true false [(480, 541)] = .nein ∧ fahrzeitHoechstens [(1320, 180)] = 480 ∧
    fahrzeitHoechstens [(1320, 179)] = 540 ∧ fahrzeitZulaessig true false [(1320, 180), (480, 300)] = .ja ∧
    fahrzeitZulaessig true false [(1320, 180), (480, 301)] = .nein ∧ zweiWochenFahrzeit 2400 2400 = true ∧
    zweiWochenFahrzeit 2400 2401 = false ∧
    fahrzeitZulaessig false true [(480, 600)] = .offen ∧ fahrzeitZulaessig false false [(480, 600)] = .nein ∧
    fahrzeitZulaessig true true [(480, 600)] = .nein ∧ pauseGenuegt false true .triebfahrzeugfuehrer 500 30 .ja = .offen ∧
    pauseGenuegt false false .triebfahrzeugfuehrer 500 30 .ja = .nein ∧ pauseGenuegt true true .triebfahrzeugfuehrer 500 30 .ja = .nein := by
  decide

/-- **Satz:** Stichtag, Grenze von zwölf Stunden, verkürzte auswärtige Ruhezeiten und das Verweisen auf § 18a. -/
theorem azg_bahn_grenzen :
    let t : Datum := ⟨2027, 1, 1⟩
    ruhefolgeZulaessig inKraftTag [⟨720, false, 1⟩] = .ja ∧ inKraftTag = ⟨2008, 7, 16⟩ ∧
    istAuswaertsVerkuerzt ⟨719, true, 1⟩ = true ∧ istAuswaertsVerkuerzt ⟨720, true, 1⟩ = false ∧
    istAuswaertsVerkuerzt ⟨600, false, 1⟩ = false ∧
    ruhefolgeZulaessig t [⟨719, false, 1⟩] = .offen ∧
    ruhefolgeZulaessig t [⟨719, false, 1⟩, ⟨721, false, 1⟩, ⟨719, false, 1⟩, ⟨721, false, 1⟩] = .nein ∧
    mindestpause .zugbegleitung 361 = 30 ∧ mindestpause .zugbegleitung 360 = 0 ∧
    ruheSonstiges OeffentlicherVerkehr18.kv OeffentlicherVerkehr18.kv 480 0 = .verkuerzt 21 ∧
    ruheSonstiges OeffentlicherVerkehr18.kv OeffentlicherVerkehr18.kv 360 1 = .verkuerzt 7 := by
  decide +kernel

end AustrianLawLean.AZG.Zugpersonal18f
