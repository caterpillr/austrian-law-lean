import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.NOeFischG.Fischerkarte
import AustrianLawLean.NOeFischG.Fischereirecht
import AustrianLawLean.OoeFischG.Legitimation
import AustrianLawLean.OoeFischG.Schonzeit

/-!
# Fischerei nach Bundesland (Niederösterreich und Oberösterreich im Vergleich)

Die Fischerei ist Landessache: Fischerkarte, Gastkarte, Lizenz, Schonzeiten und Strafen regeln die neun
Fischereigesetze der Länder. Von den neun Ländern sind zwei ausgeführt: **Niederösterreich** (NÖ
Fischereigesetz 2001, Modul `NOeFischG`) und **Oberösterreich** (Oö. Fischereigesetz 2020, Modul
`OoeFischG`). Für die übrigen sieben Länder (darunter Kärnten) antworten die Funktionen mit `none`.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“, nicht „gibt es nicht“. `some` gilt nur im Rahmen
der Dateiköpfe der Module. Ein Land kann auch ausdrücklich sagen, dass das Gesetz zu einer Frage nichts
regelt (`Mindestalter.imGesetzNichtGeregelt`); das ist etwas anderes als `none`.

## Befunde über die beiden Länder

* **Mindestalter nur in Oberösterreich (`mindestalter_vergleich`):** Die Jahresfischerkarte und die
  Gastfischerkarte gibt es in Oberösterreich ab dem vollendeten 12. Lebensjahr (§ 14 Abs 2 Z 1, § 16 Abs 3). Das
  NÖ Fischereigesetz nennt für die Fischerkarte kein Mindestalter (die Fischerkursverordnung lässt den Kurs ab 10
  zu); für Unmündige (unter 14 Jahren) verlangt es zusätzlich Lizenz und Aufsicht (§ 9 Abs 4).
* **Aufsicht bis 14 oder bis 12 (`aufsicht_bis_vergleich`):** Ein Dreizehnjähriger darf in Niederösterreich nur
  unter Aufsicht und Anwesenheit einer volljährigen Person fischen, in Oberösterreich darf er mit eigener
  Jahresfischerkarte und Lizenz allein fischen.
* **Gäste: 30 Tage oder 42 (`gasttage_vergleich`):** Niederösterreich lässt mit der Gastkarte pro Kalenderjahr
  höchstens 30 Tage fischen (Lesart des § 16 Abs 6: ein Zeitraum von 30 Tagen; die Jahresgrenze und mehrere Karten sind nicht modelliert); Oberösterreich gibt höchstens zwei Gastkarten zu je drei Wochen, das sind
  höchstens 42 Tage.
* **Schonzeit und Brittelmaß gleich (`untermassig_gleich`):** Beide Länder lassen die Aneignung (Entnahme)
  eines Tieres genau dann zu, wenn es nicht in der Schonzeit gefangen wurde und das Brittelmaß erreicht oder eine
  Ausnahme besteht. Welche Maße gelten, steht in der Verordnung (Parameter).
* **Strafen verschieden (`strafen_vergleich`):** Das bloße Nichtmitführen der Dokumente kostet in
  Niederösterreich bis zu 7 000 Euro, in Oberösterreich bis zu 2 200 Euro; Fischen ohne Legitimation in
  Niederösterreich bis zu 7 000 Euro (derselbe Rahmen wie für alle Übertretungen), in Oberösterreich bis zu
  10 000 Euro.

## Nicht modelliert

Burgenland, Kärnten, Salzburg, Steiermark, Tirol, Vorarlberg und Wien. Alles, was die Moduldateien als nicht
modelliert nennen (Verordnungen, Abgaben, Verfahren, Ermessen der Behörden, Pacht und Reviere).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fischerei

open Grundlagen

/-- Ein Mindestalter, das ein Land für die Fischerkarte vorsieht oder auch nicht. -/
inductive Mindestalter where
  /-- Die Karte gibt es erst ab dem vollendeten Lebensjahr `jahre`. -/
  | ab (jahre : Nat)
  /-- Das Gesetz nennt kein Mindestalter für die Karte. -/
  | imGesetzNichtGeregelt
  deriving DecidableEq, Repr

/-- Mindestalter für die Jahres-(Fischer-)karte: Oberösterreich § 14 Abs 2 Z 1 (12 Jahre); Niederösterreich
    nennt kein Mindestalter für die Fischerkarte (§ 14; nur die Fischerkursverordnung verlangt 10 Jahre für den
    Kurs, `NOeFischG.Fischerkarte.fischerkursMindestalter`); sonst `none`. -/
def mindestalterKarte (land : Bundesland) : Option Mindestalter :=
  match land with
  | .oberoesterreich => some (.ab OoeFischG.Legitimation.mindestalter)
  | .niederoesterreich => some .imGesetzNichtGeregelt
  | _ => none

/-- Bis zu welchem Alter (ausschließlich) man nur unter Aufsicht fischen darf: Niederösterreich unter 14
    Jahren (Unmündige, § 9 Abs 4), Oberösterreich unter 12 Jahren (§ 13 Abs 4); sonst `none`. -/
def aufsichtBis (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some 14
  | .oberoesterreich => some OoeFischG.Legitimation.mindestalter
  | _ => none

/-- Höchstzahl der Tage, die ein Gast pro Kalenderjahr mit Gastkarten fischen darf: Niederösterreich
    30 Tage (§ 16 Abs 6; Lesart: ein Zeitraum von 30 Tagen je Kalenderjahr, mehrere Karten werden nicht
    zusammengezählt, die Jahresgrenze ist nicht modelliert); Oberösterreich zwei Gastkarten zu je drei Wochen (§ 16 Abs 2 und 3), also
    2 mal 21 Tage; sonst `none`. -/
def gasttageProJahr (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some NOeFischG.Fischerkarte.gastkarteTage
  | .oberoesterreich => some (2 * OoeFischG.Legitimation.gastkarteTage)
  | _ => none

/-- Darf sich der Fischer das Tier aneignen, das (nicht) in der Schonzeit gefangen wurde, `laenge`
    Millimeter lang ist, bei Brittelmaß `mass`, mit oder ohne Ausnahme? Niederösterreich § 12 Abs 2 zweiter
    Punkt mit § 10 Abs 2, Oberösterreich § 30 Abs 2 und 3; sonst `none`. -/
def aneignungErlaubt (land : Bundesland) (schonzeit : Bool) (laenge mass : Nat) (ausnahme : Bool) :
    Option Bool :=
  match land with
  | .niederoesterreich =>
      some (decide (NOeFischG.Fischereirecht.aneignung ⟨schonzeit, laenge, mass, ausnahme⟩ = .erlaubt))
  | .oberoesterreich =>
      some (decide (OoeFischG.Schonzeit.folge ⟨schonzeit, laenge, mass, ausnahme⟩ = .entnahmeErlaubt))
  | _ => none

/-- Höchststrafe in Cent für das Fischen, ohne die Dokumente bei sich zu haben: Niederösterreich § 36 Abs 1
    Z 6 mit Abs 2 (7 000 Euro), Oberösterreich § 48 Abs 1 Z 8 (2 200 Euro); sonst `none`. -/
def hoechststrafeNichtMitgefuehrt (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some (NOeFischG.Fischereirecht.hoechst .dokumenteNichtMitgefuehrt)
  | .oberoesterreich => some (OoeFischG.Schonzeit.hoechst .legitimationNichtMitgefuehrt)
  | _ => none

/-- Höchststrafe in Cent für das Fischen ganz ohne gültige Legitimation: Niederösterreich § 36 Abs 1 Z 6
    und Abs 2 (7 000 Euro, derselbe Rahmen wie für alle Übertretungen), Oberösterreich § 48 Abs 2 Z 5
    (10 000 Euro); sonst `none`. -/
def hoechststrafeOhneLegitimation (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some NOeFischG.Fischereirecht.hoechststrafe
  | .oberoesterreich => some (OoeFischG.Schonzeit.hoechst .ohneLegitimation)
  | _ => none

/-- Beispiele: Beide Länder modelliert, alle anderen `none`. -/
example :
    mindestalterKarte .oberoesterreich = some (.ab 12) ∧
    mindestalterKarte .niederoesterreich = some .imGesetzNichtGeregelt ∧ mindestalterKarte .kaernten = none ∧
    aufsichtBis .niederoesterreich = some 14 ∧ aufsichtBis .oberoesterreich = some 12 ∧
    aufsichtBis .tirol = none ∧
    gasttageProJahr .niederoesterreich = some 30 ∧ gasttageProJahr .oberoesterreich = some 42 ∧
    gasttageProJahr .wien = none ∧
    aneignungErlaubt .niederoesterreich false 600 500 false = some true ∧
    aneignungErlaubt .oberoesterreich true 600 500 false = some false ∧
    aneignungErlaubt .oberoesterreich true 600 500 true = some true ∧
    aneignungErlaubt .kaernten false 600 500 false = none ∧
    hoechststrafeNichtMitgefuehrt .niederoesterreich = some 700000 ∧
    hoechststrafeNichtMitgefuehrt .oberoesterreich = some 220000 ∧
    hoechststrafeOhneLegitimation .niederoesterreich = some 700000 ∧
    hoechststrafeOhneLegitimation .oberoesterreich = some 1000000 ∧
    hoechststrafeOhneLegitimation .steiermark = none := by
  decide

/-- Befund: Nur Oberösterreich nennt ein Mindestalter für die Karte, und zwar 12 Jahre; in Niederösterreich
    steht keines im Gesetz. -/
theorem mindestalter_vergleich :
    mindestalterKarte .oberoesterreich = some (.ab 12) ∧
    mindestalterKarte .niederoesterreich = some .imGesetzNichtGeregelt := by
  decide

/-- Befund: Die Aufsichtsgrenze liegt in Niederösterreich höher als in Oberösterreich. -/
theorem aufsicht_bis_vergleich :
    ∃ n o, aufsichtBis .niederoesterreich = some n ∧ aufsichtBis .oberoesterreich = some o ∧ o < n := by
  exact ⟨_, _, rfl, rfl, by decide⟩

/-- Befund: Ein Gast darf in Oberösterreich pro Jahr (höchstens) länger fischen als in Niederösterreich. -/
theorem gasttage_vergleich :
    ∃ n o, gasttageProJahr .niederoesterreich = some n ∧ gasttageProJahr .oberoesterreich = some o ∧ n < o := by
  exact ⟨_, _, rfl, rfl, by decide⟩

/-- Befund: Beide Länder lassen die Aneignung bei jedem Fang unter denselben Bedingungen zu. -/
theorem untermassig_gleich (schonzeit : Bool) (laenge mass : Nat) (ausnahme : Bool) :
    aneignungErlaubt .niederoesterreich schonzeit laenge mass ausnahme =
      aneignungErlaubt .oberoesterreich schonzeit laenge mass ausnahme := by
  simp only [aneignungErlaubt, NOeFischG.Fischereirecht.aneignung, OoeFischG.Schonzeit.folge]
  cases ausnahme <;> cases schonzeit <;> by_cases h : laenge < mass <;> simp [h]

/-- Befund: Das Nichtmitführen der Dokumente ist in Niederösterreich schwerer bedroht als in
    Oberösterreich; das Fischen ohne Legitimation dagegen in Oberösterreich. -/
theorem strafen_vergleich :
    (∃ n o, hoechststrafeNichtMitgefuehrt .niederoesterreich = some n ∧
      hoechststrafeNichtMitgefuehrt .oberoesterreich = some o ∧ o < n) ∧
    (∃ n o, hoechststrafeOhneLegitimation .niederoesterreich = some n ∧
      hoechststrafeOhneLegitimation .oberoesterreich = some o ∧ n < o) := by
  exact ⟨⟨_, _, rfl, rfl, by decide⟩, ⟨_, _, rfl, rfl, by decide⟩⟩

end AustrianLawLean.Fischerei
