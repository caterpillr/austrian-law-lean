import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Kinderbildungs- und -betreuungsgesetz 2009: Gruppengröße (§ 13)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20000713, abgerufen am 27. 12. 2026, CC BY 4.0. § 13 LBG40028873 (in Kraft seit
1. Jänner 2026).

§ 13 Abs 1: Für die Inbetriebnahme einer Gruppe „ist eine Mindestanzahl von vier Kindern erforderlich.“
Abs 2: „In Kinderkrippengruppen dürfen höchstens 15 Kinder aufgenommen werden.“
Abs 3: „In Kindergartengruppen dürfen höchstens 25 Kinder aufgenommen werden. Bei der Feststellung dieser Zahl zählen
Kinder, die das dritte Lebensjahr noch nicht vollendet haben, eineinhalbfach.“
Abs 4: „In Hortgruppen dürfen höchstens 25 Kinder aufgenommen werden.“
Abs 5: Alterserweiterte Kindergartengruppen höchstens 25; Kinder unter drei und schulpflichtige Kinder zählen
„eineinhalbfach“. „Es dürfen pro Gruppe höchstens drei Kinder unter drei Jahren aufgenommen werden.“
Abs 6: „Pro Gruppe dürfen höchstens drei Kinder mit erhöhtem Förderbedarf aufgenommen werden.“

§ 13 Abs 7: Überschreitungen der Abs 2 bis 6 sind im Einvernehmen zwischen Rechtsträger und pädagogischer Leitung
zulässig, wenn Pädagogik und Sicherheit gewährleistet sind, „zumindest ein berücksichtigungswürdiger Grund“ vorliegt, die
Überschreitung der Bildungsdirektion „mindestens zwei Wochen vorher mitgeteilt wird“ und ihr ein Konzept vorgelegt wird.

§ 13 Abs 9: „In den Ferienzeiten gemäß § 2 Schulzeitgesetz 1985, … zählen abweichend von § 13 Abs. 5 schulpflichtige Kinder
nur einfach.“

§ 13 Abs 12: Eine Herabsetzung der Höchstgruppengröße ist bei festgestelltem Bedarf „für einen Zeitraum von bis zu einem
Jahr zulässig“.

## Geltungsbeginn

Die modellierte Fassung gilt seit 1. Jänner 2026; davor antworten die Funktionen `none`. Die frühere Fassung ist nicht
verglichen. § 35 Abs 5 (Aufnahme unter drei in die Krippe bei fehlenden Maßnahmen bis 2012) ist ausgelaufen und nicht
modelliert.

## Lesarten

* **Eineinhalbfach ohne Rundungsregel.** Das Gesetz rundet nicht; das Modell vergleicht die doppelte Summe mit 50 (eine
  Summe von 25,5 ist zu viel).
* **Mindestanzahl und Überschreitung.** Abs 1 betrifft die Inbetriebnahme, nicht den laufenden Betrieb.
* **Zwei Wochen** sind 14 Kalendertage vor dem Tag, ab dem die Überschreitung gilt.

## Rechtsprechung

Abgefragt am 27. 12. 2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG 2 Rechtssätze zum OÖ KBBG; VwGH, VfGH 0) und
‚Bgld KBBG‘ (LVwG Burgenland: Entscheidungstexte zu § 31 Abs 1 und zu § 24; VwGH, VfGH 0). Keine Entscheidung zu § 13.

## Befunde

* In einer Kindergartengruppe mit 16 Kindern ab drei und sechs unter drei ist mit 25 (gewichtet) die Grenze erreicht.

## Nicht modelliert

* § 13 Abs 8 (zusätzliche Aufnahme schulpflichtiger Kinder in den Ferien), Abs 10 und 11 (Untersagung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Bgld. KBBG 2009 (Burgenland): Höchstzahlen je Gruppe mit eineinhalbfacher Zählung, drei unter drei, drei mit Förderbedarf, Überschreitung, Herabsetzung | `kiga_grenzen`, `bgld_ueberschreitung_grenzen`

namespace AustrianLawLean.BgldKBBG.Gruppen

open AustrianLawLean.Grundlagen

/-- Die modellierte Fassung des § 13 gilt ab dem 1. Jänner 2026. -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-- Arten der Gruppen (§ 12). -/
inductive Art where
  | krippe
  | kindergarten
  | hort
  | alterserweitert
  deriving DecidableEq, Repr

/-- Die Kinder einer Gruppe: `unterDrei`, `schulpflichtig` (nur bei der alterserweiterten Gruppe gewichtet), `uebrige` und
die Zahl mit erhöhtem Förderbedarf. -/
structure Kinder where
  unterDrei : Nat
  schulpflichtig : Nat
  uebrige : Nat
  foerderbedarf : Nat
  deriving DecidableEq, Repr

def Kinder.koepfe (k : Kinder) : Nat := k.unterDrei + k.schulpflichtig + k.uebrige

/-- Die doppelte gewichtete Zahl: Köpfe doppelt, dazu je ein Halbes (also 1) für jedes eineinhalbfach zählende Kind. -/
def doppelt (a : Art) (ferien : Bool) (k : Kinder) : Nat :=
  match a with
  | .krippe | .hort => 2 * k.koepfe
  | .kindergarten => 2 * k.koepfe + k.unterDrei
  | .alterserweitert => 2 * k.koepfe + k.unterDrei + (if ferien then 0 else k.schulpflichtig)

/-- § 13 Abs 2 bis 5: die Höchstzahl der Art. -/
def hoechstzahl : Art → Nat
  | .krippe => 15
  | .kindergarten | .hort | .alterserweitert => 25

/-- Hält die Gruppe die Höchstzahlen der Abs 2 bis 6 ein? Ohne Überschreitung nach Abs 7. `none` vor 2026. -/
def einhaltung (stichtag : Datum) (a : Art) (ferien : Bool) (k : Kinder) : Option Bool :=
  if !ab2026 stichtag then none
  else some (decide (doppelt a ferien k ≤ 2 * hoechstzahl a) &&
    (a != .alterserweitert || decide (k.unterDrei ≤ 3)) && decide (k.foerderbedarf ≤ 3))

/-- § 13 Abs 1: Für die Inbetriebnahme einer Gruppe sind mindestens vier Kinder erforderlich. -/
def inbetriebnahme (stichtag : Datum) (kinder : Nat) : Option Bool :=
  if !ab2026 stichtag then none else some (decide (4 ≤ kinder))

/-- § 13 Abs 7: Überschreitung der Höchstzahl im Einvernehmen: Grundsätze gewährleistet, berücksichtigungswürdiger Grund,
Mitteilung an die Bildungsdirektion mindestens 14 Tage vorher und vorgelegtes Konzept. -/
def ueberschreitungZulaessig (stichtag : Datum) (einvernehmen grundsaetze grund konzept : Bool) (mitgeteilt ab : Datum) :
    Option Bool :=
  if !ab2026 stichtag then none
  else some (einvernehmen && grundsaetze && grund && konzept &&
    decide (Datum.toTag mitgeteilt + 14 ≤ Datum.toTag ab))

/-- § 13 Abs 12: Herabsetzung der Höchstzahl für höchstens ein Jahr, bei festgestelltem Bedarf und pädagogisch begründeter
Stellungnahme (Gemeinderat oder Kollegialorgan beschließt). -/
def herabsetzungZulaessig (stichtag : Datum) (bedarf stellungnahme beschluss : Bool) (von bis : Datum) : Option Bool :=
  if !ab2026 stichtag || Datum.lt bis von then none
  else some (bedarf && stellungnahme && beschluss && Datum.lt bis (Datum.plusJahre von 1))

/-! ## Grenzen und Beispiele -/

/-- Kindergarten: 16 ältere und sechs unter drei sind 25; ein Kind mehr ist zu viel. Krippe 15, Hort 25. -/
theorem kiga_grenzen :
    einhaltung ⟨2026, 12, 27⟩ .kindergarten false ⟨6, 0, 16, 0⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .kindergarten false ⟨6, 0, 17, 0⟩ = some false ∧
    einhaltung ⟨2026, 12, 27⟩ .kindergarten false ⟨1, 0, 24, 0⟩ = some false ∧
    einhaltung ⟨2026, 12, 27⟩ .krippe false ⟨15, 0, 0, 0⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .krippe false ⟨16, 0, 0, 0⟩ = some false ∧
    einhaltung ⟨2026, 12, 27⟩ .hort false ⟨0, 25, 0, 3⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .hort false ⟨0, 25, 0, 4⟩ = some false ∧
    einhaltung ⟨2025, 12, 31⟩ .hort false ⟨0, 1, 0, 0⟩ = none := by
  decide

/-- Alterserweiterte Gruppe: höchstens drei unter drei; Schulpflichtige zählen 1,5, in den Ferien einfach. -/
theorem bgld_aeg_grenzen :
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert false ⟨3, 10, 5, 0⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert false ⟨3, 10, 6, 0⟩ = some false ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert true ⟨3, 10, 6, 0⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert false ⟨4, 0, 0, 0⟩ = some false ∧
    inbetriebnahme ⟨2026, 12, 27⟩ 4 = some true ∧ inbetriebnahme ⟨2026, 12, 27⟩ 3 = some false := by
  decide

/-- Überschreitung nur mit allen Voraussetzungen und 14 Tagen Vorlauf; Herabsetzung höchstens ein Jahr. -/
theorem bgld_ueberschreitung_grenzen :
    ueberschreitungZulaessig ⟨2027, 1, 1⟩ true true true true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some true ∧
    ueberschreitungZulaessig ⟨2027, 1, 1⟩ true true true true ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = some false ∧
    ueberschreitungZulaessig ⟨2027, 1, 1⟩ true true false true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some false ∧
    ueberschreitungZulaessig ⟨2027, 1, 1⟩ true true true true ⟨2027, 3, 20⟩ ⟨2027, 3, 15⟩ = some false ∧
    herabsetzungZulaessig ⟨2027, 1, 1⟩ true true true ⟨2027, 9, 6⟩ ⟨2028, 9, 5⟩ = some true ∧
    herabsetzungZulaessig ⟨2027, 1, 1⟩ true true true ⟨2027, 9, 6⟩ ⟨2028, 9, 6⟩ = some false ∧
    herabsetzungZulaessig ⟨2027, 1, 1⟩ true false true ⟨2027, 9, 6⟩ ⟨2028, 1, 1⟩ = some false := by
  decide +kernel

/-! ## Sätze -/

/-- In den Ferien ist die gewichtete Zahl nie größer als außerhalb. -/
theorem ferien_nie_strenger (a : Art) (k : Kinder) : doppelt a true k ≤ doppelt a false k := by
  cases a <;> simp [doppelt]

example : doppelt .alterserweitert true ⟨1, 4, 2, 0⟩ ≤ doppelt .alterserweitert false ⟨1, 4, 2, 0⟩ :=
  ferien_nie_strenger .alterserweitert _

end AustrianLawLean.BgldKBBG.Gruppen
