import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Kinderbildungs- und -betreuungsgesetz 2009: Personaleinsatz und Fortbildung (§§ 14 und 32)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20000713, abgerufen am 27. 12. 2026, CC BY 4.0. § 14 LBG40026979 (in Kraft seit
1. Oktober 2024), § 32 LBG40028883 (seit 1. Jänner 2026).

§ 14 Abs 3: „In allen Kinderbildungs- und -betreuungseinrichtungen ist zumindest eine pädagogische Fachkraft pro Gruppe
einzusetzen.“

§ 14 Abs 4: Zusätzlich eine Assistenz- oder Hilfskraft: Z 1 in eingruppigen Kindergärten, alterserweiterten Kindergärten und
Horten „für mindestens die Hälfte der Öffnungszeit pro Gruppe“; Z 2 in mehrgruppigen (alterserweiterten) Kindergärten für
eine Gruppe mindestens die Hälfte der Öffnungszeit, „mindestens aber im Beschäftigungsausmaß von 20 Wochenstunden“; Z 3 „Für
jede weitere Gruppe sowie jede Gruppe in mehrgruppigen Horten“ mindestens zehn Wochenstunden.

§ 14 Abs 11: In Kinderkrippengruppen dürfen in der Randzeit bei Betreuung durch die Assistenz- oder Hilfskraft „nicht mehr
als sechs Kinder anwesend sein“.

§ 14 Abs 12: Bei Abwesenheit der Fachkraft ist die Hilfskraft „für einen Zeitraum von höchstens zwölf aufeinander folgenden
Tagen“, die Assistenzkraft „für einen Zeitraum von höchstens 40 aufeinander folgenden Tagen“ befugt, die pädagogische
Betreuung zu übernehmen.

§ 32: Fortbildung der Fachkräfte „im Ausmaß von drei Tagen“, der Assistenz- und Hilfskräfte „im Ausmaß von zwei Tagen“ je
Kindergartenjahr.

## Geltungsbeginn

Für Stichtage vor dem 1. Oktober 2024 (§ 14) bzw. 1. Jänner 2026 (§ 32) antworten die Funktionen `none`; die früheren
Fassungen sind nicht verglichen.

## Lesarten

* **Beschäftigungsausmaß in Wochenstunden.** Z 2 und 3 nennen Wochenstunden; „mindestens die Hälfte der Öffnungszeit“
  und 20 Stunden gelten nach Z 2 nebeneinander (der höhere Wert entscheidet).
* **Eingruppig** (Z 1) nennt keine 20 Stunden.
* **Aufeinander folgende Tage** sind Kalendertage.
* **Ferienzeiten** (Abs 7 Satz 2) sind eine Eingabe; dort gilt die Tagesgrenze des Abs 12 nicht.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚Bgld KBBG‘): keine Entscheidung zu §§ 14, 32.

## Befunde

* In einem mehrgruppigen Kindergarten mit 30 Wochenstunden Öffnung braucht die erste Gruppe 20 Stunden, nicht 15.

## Nicht modelliert

* § 14 Abs 1, 2, 3a (Anstellungserfordernisse), Abs 4 Z 4 und 5, Abs 5 (Krippenassistenz für die Kernzeit), Abs 6
  (Stützkräfte), Abs 7 (außer Satz 2 bei der Vertretung), Abs 8 bis 10, § 14a (Anerkennung von Qualifikationen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 und 32 Bgld. KBBG 2009 (Burgenland): Assistenzstunden je Gruppe, sechs Kinder in der Krippen-Randzeit, Vertretung der Fachkraft zwölf bzw. 40 Tage, Fortbildung | `assistenz_stunden`, `vertretung_tage`

namespace AustrianLawLean.BgldKBBG.Personal

open AustrianLawLean.Grundlagen

/-- § 14 seit 1. Oktober 2024. -/
def ab2024 (stichtag : Datum) : Bool := Datum.le ⟨2024, 10, 1⟩ stichtag

/-- Die Einrichtungen des § 14 Abs 4: Kindergärten (auch alterserweiterte) und Horte. -/
inductive Einrichtung where
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- Mindestausmaß der Assistenz- oder Hilfskraft in Wochenminuten für die Gruppe Nummer `gruppe` (1 bis `gruppen`) bei
`oeffnung` Minuten Wochenöffnung (`gruppe = 1` ist die eine Gruppe der Z 2; halbe Minuten aufgerundet). `none` für eine
unmögliche Gruppennummer und vor der Fassung. Lesart: Gerechnet werden nur die halbe Öffnungszeit und die Wochenstunden;
§ 14 Abs 7 Satz 1 (Einsatz „jedenfalls für die gesamte Kernzeit“) kann mehr verlangen und ist nicht gerechnet. -/
def assistenzMinuten (stichtag : Datum) (e : Einrichtung) (gruppen gruppe oeffnung : Nat) : Option Nat :=
  if !ab2024 stichtag || gruppe = 0 || gruppen < gruppe then none
  else some <|
    if gruppen = 1 then (oeffnung + 1) / 2
    else if e = .hort then 10 * 60
    else if gruppe = 1 then max ((oeffnung + 1) / 2) (20 * 60)
    else 10 * 60

/-- § 14 Abs 11 Satz 3: Kinderkrippe in der Randzeit allein mit Assistenz- oder Hilfskraft höchstens sechs Kinder. -/
def krippeRandzeitAllein (stichtag : Datum) (kinder : Nat) : Option Bool :=
  if !ab2024 stichtag then none else some (decide (kinder ≤ 6))

/-- Die vertretende Kraft (§ 14 Abs 12). -/
inductive Kraft where
  | hilfskraft
  | assistenzkraft
  deriving DecidableEq, Repr

/-- § 14 Abs 12: Darf die Kraft auf Anordnung die pädagogische Betreuung für `tage` aufeinander folgende Tage übernehmen?
Hilfskraft höchstens zwölf, Assistenzkraft höchstens 40. In den Ferienzeiten (`ferien`) kann statt der Fachkraft eine
Assistenz- oder Hilfskraft eingesetzt werden (Abs 7 Satz 2). Vorausgesetzt ist eine Abwesenheit „infolge Krankheit oder
sonstiger triftiger Gründe“; ob sie vorliegt, wird nicht geprüft. -/
def vertretungZulaessig (stichtag : Datum) (angeordnet ferien : Bool) (k : Kraft) (tage : Nat) : Option Bool :=
  if !ab2024 stichtag then none
  else some (ferien || (angeordnet && decide (tage ≤ match k with | .hilfskraft => 12 | .assistenzkraft => 40)))

/-- § 32: Tage Fortbildung je Kindergartenjahr: Fachkraft drei, Assistenz- und Hilfskraft zwei. -/
def fortbildungTage (stichtag : Datum) (fachkraft : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none else some (if fachkraft then 3 else 2)

/-! ## Beispiele -/

/-- Eingruppig die halbe Öffnungszeit; mehrgruppig die erste Gruppe mindestens 20 Stunden, weitere zehn; mehrgruppige Horte
jede Gruppe zehn (Zahlen in Minuten). -/
theorem assistenz_stunden :
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 1 1 (30 * 60) = some (15 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 2 1 (30 * 60) = some (20 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 2 1 (50 * 60) = some (25 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 2 1 (40 * 60 + 30) = some (20 * 60 + 15) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 3 2 (50 * 60) = some (10 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .hort 2 1 (40 * 60) = some (10 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .hort 1 1 (20 * 60) = some (10 * 60) ∧
    assistenzMinuten ⟨2026, 12, 27⟩ .kindergarten 2 3 (30 * 60) = none ∧
    assistenzMinuten ⟨2024, 9, 30⟩ .kindergarten 1 1 (30 * 60) = none := by
  decide

/-- Zwölf Tage für die Hilfskraft, 40 für die Assistenzkraft, in den Ferien ohne Tagesgrenze; sechs Kinder in der
Krippen-Randzeit. -/
theorem vertretung_tage :
    vertretungZulaessig ⟨2026, 12, 27⟩ true false .hilfskraft 12 = some true ∧
    vertretungZulaessig ⟨2026, 12, 27⟩ true false .hilfskraft 13 = some false ∧
    vertretungZulaessig ⟨2026, 12, 27⟩ true false .assistenzkraft 40 = some true ∧
    vertretungZulaessig ⟨2026, 12, 27⟩ true false .assistenzkraft 41 = some false ∧
    vertretungZulaessig ⟨2026, 12, 27⟩ false false .hilfskraft 1 = some false ∧
    vertretungZulaessig ⟨2026, 12, 27⟩ false true .hilfskraft 20 = some true ∧
    krippeRandzeitAllein ⟨2026, 12, 27⟩ 6 = some true ∧ krippeRandzeitAllein ⟨2026, 12, 27⟩ 7 = some false ∧
    fortbildungTage ⟨2026, 12, 27⟩ true = some 3 ∧ fortbildungTage ⟨2026, 12, 27⟩ false = some 2 ∧
    fortbildungTage ⟨2025, 12, 31⟩ true = none := by
  decide

/-- In einem mehrgruppigen Kindergarten verlangt die erste Gruppe nie weniger als eine weitere. -/
theorem erste_gruppe_mehr (s : Datum) (g o a b : Nat) (hg : 2 ≤ g)
    (ha : assistenzMinuten s .kindergarten g 1 o = some a)
    (hb : assistenzMinuten s .kindergarten g g o = some b) : b ≤ a := by
  unfold assistenzMinuten at ha hb
  split at ha
  · exact absurd ha (by simp)
  · split at hb
    · exact absurd hb (by simp)
    · have h1 : ¬ g = 1 := by omega
      have h2 : ¬ (Einrichtung.kindergarten = .hort) := by decide
      simp only [ite_eq_right h1, ite_eq_right h2, Option.some.injEq] at ha hb
      simp only [↓reduceIte] at ha hb
      omega

example : (10 * 60 : Nat) ≤ 20 * 60 :=
  erste_gruppe_mehr ⟨2026, 12, 27⟩ 2 (30 * 60) (20 * 60) (10 * 60) (by decide) (by decide) (by decide)

end AustrianLawLean.BgldKBBG.Personal
