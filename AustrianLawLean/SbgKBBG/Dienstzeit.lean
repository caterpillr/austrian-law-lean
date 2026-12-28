import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-! # Salzburger Kinderbildungs- und -betreuungsgesetz 2019: gruppenarbeitsfreie Dienstzeit und Erholungsurlaub (§§ 32 und 34 S. KBBG)

Keine Rechtsauskunft. Siehe README.

**Fassung:** Stand 28. 12. 2026. Dokumentnummern: § 32 LSB40030222 (in Kraft seit 1. 1. 2026, LGBl. Nr. 130/2025), § 34 LSB40022883 (seit
1. 9. 2019 unverändert).

Wortlaut aus dem RIS, Gesetzesnummer 20001217, CC BY 4.0. „Gruppenarbeitsfreie Dienstzeit“ sind Wochenstunden für Vorbereitung, Eltern- und
Teamarbeit und Verwaltung, in denen keine Gruppe betreut wird.

**§ 32 Abs 1:** „Dem pädagogischen und sonderpädagogischen Personal von institutionellen Einrichtungen öffentlicher Rechtsträger steht pro
Gruppe vorbehaltlich des Abs 2 und des Abs 2a“ … „zumindest die im Folgenden festgelegte wöchentliche Gesamtstundenanzahl als Dienstzeit zu,
die von der Gruppenarbeit frei zu bleiben hat“.

**§ 32 Abs 2:** „Abweichend von Abs 1 steht pädagogischen Fachkräften für Kindergartengruppen öffentlicher Rechtsträger unabhängig von der
Anzahl der betreuten Kinder die im Abs 1 festgelegte gruppenarbeitsfreie Dienstzeit für Gruppen ab 17 genehmigten Betreuungsplätzen zu.“

**§ 32 Abs 4:** „Mindestens die Hälfte der gruppenarbeitsfreien Dienstzeit ist in der institutionellen Einrichtung zu verbringen.“

**§ 34 Abs 1:** Fachkräften und Zusatzkräften in Einrichtungen des Landes und der Stadt Salzburg gebührt ein Erholungsurlaub nach dem
Dienstrecht, „mindestens jedoch fünf Wochen“.

## Lesarten

* **Zusatz je Kind bei sonderpädagogischen Fachkräften in Kindergartengruppen** (Abs 2a). Die Tabelle setzt „1 Stunde je Kind, wenn mehr als 3
  Kinder betreut werden“ in eine zweite Zeile neben „weniger als 60 %“. Zwei Fragen bleiben offen: Zählt jedes Kind oder nur jedes über drei,
  und gilt der Zusatz auch bei 60 % und mehr? Im Tabellenbau der Webfassung überspannt die Zelle ‚weniger als 60 %‘ die Zusatzzeile, der
  Zusatz steht also jedenfalls dort. Das Ergebnis ist ein Bereich (`Stunden.zwischen`), dessen Grenzen die Lesarten sind.
* **Zusatz je Kind bei pädagogischen Fachkräften** (Abs 1): Die Zeile nennt die ‚(sonder-)pädagogische Fachkraft‘. Die Stunden stehen je
  Gruppe zu und werden nach Abs 3 zugeteilt; wie viel davon auf die pädagogische Fachkraft fällt, und ob der Verweis des Abs 2 die Zeile
  mitnimmt, ist offen. Das Ergebnis reicht von der Grundzahl bis zur Grundzahl samt Zusatz (eine Stunde je Kind, höchstens vier).
* **Sonderpädagogische Fachkräfte außerhalb von Kindergartengruppen:** Die Tabelle des Abs 1 nennt sie nur in der Zeile je Kind mit Bedarf
  an inklusiver Entwicklungsbegleitung (höchstens vier Stunden je Gruppe). Eine Grundzahl nennt sie für sie nicht; ohne ein solches Kind ist nichts geregelt (`none`).
* **Private Rechtsträger:** § 32 nennt nur öffentliche. Für private ist nichts geregelt (`none`), nicht ‚null Stunden‘.
* **Aufteilung** (Abs 3): Der Rechtsträger teilt zu und kann ein Jahreskontingent festlegen. Die Zahlen hier sind die Wochenstunden des
  Gesetzes, und zwar Mindeststunden (‚zumindest‘).

## Rechtsprechung

Abfragen vom 28. 12. 2026 (über die RIS-Webseite): VwGH nach ‚S.KBBG‘ (Rechtssätze und Entscheidungstexte) ein Treffer, Ra 2021/11/0103, der die
Tageseltern betrifft (siehe `SbgKBBG/Tageseltern`); LVwG Salzburg nach ‚S.KBBG‘ und nach dem Gesetzesnamen keine Entscheidung zum Salzburger
Gesetz. In den Rechtssätzen von OGH und VfGH zur Norm ‚S.KBBG‘ keiner. Vorgängergesetze nicht geprüft.
Keine Entscheidung zur gruppenarbeitsfreien Dienstzeit oder zum Urlaub gefunden.

## Befunde

* Kindergartengruppen mit höchstens 16 Plätzen geben der Gruppenführung dieselben Stunden wie große Gruppen (`kindergarten_wie_gross`).
* In der Zeile für die pädagogischen Fachkräfte (Abs 1 und 2, ohne die Grundzahl des Abs 2a) gibt bei gleicher Gruppengröße und gleichem
  Einsatz ein größeres Ausmaß nie eine kleinere Grundzahl (`mehr_ausmass_nie_weniger`).

## Geltungsbeginn

§ 32 wird für die Fassung ab 1. Jänner 2026 gerechnet (§ 80 Abs 1 Z 1 S. KBBG, LGBl Nr 130/2025), davor `none`. § 34 (seit 1. September 2019 unverändert) braucht keinen Stichtag.

Funktionen ohne `stichtag` beschreiben den am 28. Dezember 2026 geltenden Text.

## Nicht modelliert

§ 32 Abs 3 (Zuteilung und Jahreskontingent), die anteilige Teilung des Zusatzes bei mehreren sonderpädagogischen Fachkräften, § 33
(Fortbildung, in `SbgKBBG/Personal`), § 34 Abs 1 zweiter Satz (Verbrauch in Schließzeiten), § 34 Abs 2 (Dienstfreistellung in den Ferien und Zeitausgleich).
-/

-- Modultabelle: §§ 32 und 34 S. KBBG 2019 (Salzburg): gruppenarbeitsfreie Dienstzeit nach Gruppengröße, Einsatz und Beschäftigungsausmaß, Mindesturlaub | `kindergarten_wie_gross`, `mehr_ausmass_nie_weniger`

namespace AustrianLawLean.SbgKBBG.Dienstzeit

open AustrianLawLean.Grundlagen

/-- § 32 wird ab der Fassung vom 1. Jänner 2026 gerechnet. -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-- Die Gruppe: Kindergartengruppe (Abs 2) oder eine andere, mit der Zahl der genehmigten Betreuungsplätze. -/
structure Gruppe where
  kindergarten : Bool
  genehmigtePlaetze : Nat
  deriving DecidableEq, Repr

/-- Der Einsatz. -/
inductive Einsatz where
  | gruppenfuehrend
  | nichtGruppenfuehrend
  | sonderpaedagogisch
  deriving DecidableEq, Repr

/-- Wochenstunden: ein fester Wert oder ein Bereich zwischen zwei Lesarten. -/
inductive Stunden where
  | genau (h : Nat)
  | zwischen (mindestens hoechstens : Nat)
  deriving DecidableEq, Repr

/-- Aus den beiden Grenzen; gleich, so steht es fest. -/
def Stunden.aus (a b : Nat) : Stunden := if a = b then .genau a else .zwischen a b

/-- Die Zeilen der Tabelle des Abs 1 für die Gruppenführung und die weitere Fachkraft. `ausmass` in Hundertstel Prozent der Normalarbeitszeit
    (8000 = 80 %). -/
def paedagogisch (gross : Bool) (e : Einsatz) (ausmass : Nat) : Nat :=
  match e with
  | .gruppenfuehrend => if 8000 ≤ ausmass then (if gross then 7 else 4) else (if gross then 5 else 3)
  | .nichtGruppenfuehrend => if gross then (if 8000 ≤ ausmass then 2 else 1) else 1
  | .sonderpaedagogisch => 0

/-- Die Grundzahl des Abs 2a (sonderpädagogische Fachkraft in einer Kindergartengruppe). -/
def sonderKindergartenGrund (ausmass : Nat) : Nat :=
  if ausmass < 6000 then 3 else if ausmass < 8000 then 5 else 6

/-- **§ 32 Abs 1, 2 und 2a:** die wöchentlichen Mindeststunden gruppenarbeitsfreier Dienstzeit. `kinderIE`: Kinder mit Bedarf an inklusiver
    Entwicklungsbegleitung, die die Fachkraft betreut. Vertretende Zusatzkräfte (Vertretung ab einer Woche) stehen an der Stelle der Fachkraft.
    `none`: nicht geregelt (privater Träger; sonderpädagogische Fachkraft außerhalb des Kindergartens ohne Kind mit Bedarf) oder vor der
    gerechneten Fassung. -/
def gruppenarbeitsfrei (stichtag : Datum) (oeffentlich : Bool) (g : Gruppe) (e : Einsatz) (ausmass kinderIE : Nat) : Option Stunden :=
  if !ab2026 stichtag || !oeffentlich then none
  else match e with
    | .sonderpaedagogisch =>
      if g.kindergarten then
        let grund := sonderKindergartenGrund ausmass
        some (if kinderIE ≤ 3 then .genau grund
          else if ausmass < 6000 then Stunden.aus (grund + (kinderIE - 3)) (grund + kinderIE)
          else Stunden.aus grund (grund + kinderIE))
      else if kinderIE = 0 then none else some (.genau (min kinderIE 4))
    | _ =>
      let grund := paedagogisch (g.kindergarten || decide (17 ≤ g.genehmigtePlaetze)) e ausmass
      some (Stunden.aus grund (grund + min kinderIE 4))

/-- Kindergartengruppe mit 12 Plätzen, Kleinkindgruppe mit 16 und 17 Plätzen. -/
example : gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 12⟩ .gruppenfuehrend 10000 0 = some (.genau 7) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 16⟩ .gruppenfuehrend 8000 0 = some (.genau 4) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 16⟩ .gruppenfuehrend 7999 0 = some (.genau 3) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .gruppenfuehrend 8000 0 = some (.genau 7) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .gruppenfuehrend 7999 0 = some (.genau 5) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 16⟩ .nichtGruppenfuehrend 10000 0 = some (.genau 1) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .nichtGruppenfuehrend 8000 0 = some (.genau 2) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .nichtGruppenfuehrend 7999 0 = some (.genau 1) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ false ⟨false, 17⟩ .gruppenfuehrend 10000 0 = none ∧
    gruppenarbeitsfrei ⟨2025, 12, 31⟩ true ⟨false, 17⟩ .gruppenfuehrend 10000 0 = none ∧
    gruppenarbeitsfrei ⟨2026, 1, 1⟩ true ⟨false, 17⟩ .gruppenfuehrend 10000 0 = some (.genau 7) ∧
    paedagogisch true .sonderpaedagogisch 10000 = 0 := by decide

/-- Sonderpädagogik: Zusatz je Kind ab dem vierten Kind, sonst die Grundzahl; außerhalb des Kindergartens nur die Zeile je Kind. -/
example : gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 5999 3 = some (.genau 3) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 5999 4 = some (.zwischen 4 7) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 6000 3 = some (.genau 5) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 6000 4 = some (.zwischen 5 9) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 7999 4 = some (.zwischen 5 9) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 8000 0 = some (.genau 6) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 15⟩ .sonderpaedagogisch 10000 0 = none ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 15⟩ .sonderpaedagogisch 10000 3 = some (.genau 3) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 15⟩ .sonderpaedagogisch 10000 5 = some (.genau 4) := by decide

/-- Zusatz je Kind auch bei pädagogischen Fachkräften, als Bereich und höchstens vier Stunden. -/
example : gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 16⟩ .gruppenfuehrend 10000 2 = some (.zwischen 4 6) ∧
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .nichtGruppenfuehrend 10000 5 = some (.zwischen 2 6) := by decide

/-- **§ 32 Abs 2:** In der Kindergartengruppe ist die Zahl der Plätze für die pädagogischen Fachkräfte ohne Bedeutung: Sie steht wie in einer
    anderen Gruppe ab 17 Plätzen. -/
theorem kindergarten_wie_gross (stichtag : Datum) (oeff : Bool) (n m a k : Nat) (e : Einsatz) (he : e ≠ .sonderpaedagogisch) (hm : 17 ≤ m) :
    gruppenarbeitsfrei stichtag oeff ⟨true, n⟩ e a k = gruppenarbeitsfrei stichtag oeff ⟨false, m⟩ e a k := by
  unfold gruppenarbeitsfrei
  cases e <;> simp_all

example : gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 8⟩ .gruppenfuehrend 9000 0
    = gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨false, 17⟩ .gruppenfuehrend 9000 0 :=
  kindergarten_wie_gross _ _ _ _ _ _ _ (by decide) (by decide)

/-- **Ein größeres Beschäftigungsausmaß gibt den pädagogischen Fachkräften nie weniger Stunden.** -/
theorem mehr_ausmass_nie_weniger (gross : Bool) (e : Einsatz) (a b : Nat) (h : a ≤ b) :
    paedagogisch gross e a ≤ paedagogisch gross e b := by
  have hab : 8000 ≤ a → 8000 ≤ b := fun ha => Nat.le_trans ha h
  cases e <;> cases gross <;> simp only [paedagogisch] <;> repeat' split
  all_goals omega

example : paedagogisch true .gruppenfuehrend 5000 ≤ paedagogisch true .gruppenfuehrend 10000 :=
  mehr_ausmass_nie_weniger true .gruppenfuehrend 5000 10000 (by decide)

/-- **§ 32 Abs 4:** Mindestens die Hälfte ist in der Einrichtung zu verbringen (`inMinuten` von `gesamtMinuten`). -/
def aufenthaltGenuegt (gesamtMinuten inMinuten : Nat) : Bool := decide (gesamtMinuten ≤ 2 * inMinuten)

example : aufenthaltGenuegt 420 210 = true ∧ aufenthaltGenuegt 420 209 = false ∧ aufenthaltGenuegt 180 180 = true := by decide

/-- **§ 34 Abs 1:** Erreicht ein Anspruch von `wochen` Wochen die Untergrenze von fünf Wochen? Der Urlaub richtet sich „nach den jeweils in
    Betracht kommenden dienstrechtlichen Bestimmungen“; diese können mehr geben, und das prüft die Funktion nicht. Nur für Fachkräfte und
    Zusatzkräfte in Einrichtungen des Landes und der Stadt Salzburg geregelt, sonst `none`. -/
def mindesturlaubErreicht (landOderStadtSalzburg : Bool) (wochen : Nat) : Option Bool :=
  if landOderStadtSalzburg then some (decide (5 ≤ wochen)) else none

/-- Fünf Wochen erreichen die Untergrenze; ob das Dienstrecht sechs gibt, bleibt außer Betracht. -/
example : mindesturlaubErreicht true 5 = some true ∧ mindesturlaubErreicht true 4 = some false ∧ mindesturlaubErreicht false 4 = none := by
  decide

end AustrianLawLean.SbgKBBG.Dienstzeit
