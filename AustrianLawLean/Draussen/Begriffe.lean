import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinsame Begriffe der Übersicht ‚Draußen‘

Die Eingaben der Landesmodule zu Zelten und Campieren, Betteln und Baumschutz: ein Ort, ein Bettelfall, wer einen Baum schützen
kann und was beim Ersatz gilt. Die Begriffe selbst sind keine Rechtsregel; was sie in einem Land heißen, steht im jeweiligen Modul.

## Befunde

* **Befund:** Der Grundfall eines Bettelfalls ist stilles Betteln ohne eines der Merkmale (`grundfall_passiv`).

## Nicht modelliert

* Die Einzelheiten der Verordnungen der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Eingaben für die Übersicht ‚Draußen‘ | `grundfall_passiv`

set_option autoImplicit false

namespace AustrianLawLean.Draussen

open AustrianLawLean.Grundlagen.Wertung

/-- Zelt, oder Wohnwagen und Wohnmobil. -/
inductive Unterkunft where
  | zelt
  | wohnmobil
  deriving DecidableEq, Repr

/-- Der Ort außerhalb eines Campingplatzes. -/
structure Ort where
  /-- Freie Landschaft, Grünland: der jeweilige Begriff des Landes. -/
  frei : Bool
  /-- Haus-, Obst- oder Vorgarten bei einem Wohngebäude. -/
  hausgarten : Bool
  /-- Die verfügungsberechtigte Person stimmt zu (in Oberösterreich: duldet ohne Gewinnabsicht). -/
  zustimmung : Bool
  /-- Verordnung der Gemeinde oder Untersagung des Bürgermeisters für diesen Ort. -/
  gemeindeVerbot : Wertung
  /-- Die Gemeinde hat für den Grund das Kampieren erlaubt (Tirol). -/
  gemeindeErlaubt : Wertung
  /-- Nächtigen im Rahmen des Tourismus (Tirol). -/
  tourismus : Bool
  /-- Ein im Freien gelegener öffentlicher Ort, etwa Straße, Platz oder Park (Wien). -/
  oeffentlich : Bool
  /-- Touristisches Lager von mehr als einer Woche für mehr als zehn Personen (Niederösterreich, § 21 Abs 2 NÖ ROG). -/
  grosslager : Wertung

/-- Ein Bettelfall mit seinen Merkmalen. -/
structure BettelFall where
  aufdringlich : Bool
  gewerbsmaessig : Bool
  gruppe : Bool
  /-- Eine unmündige Person wird zum Betteln veranlasst oder mitgeführt. -/
  kind : Bool
  /-- Die unmündige Person wirkt aktiv mit. -/
  kindAktiv : Bool
  /-- Ein Tier ist dabei (kein Assistenzhund). -/
  tier : Bool
  /-- Das Tier soll den Ertrag steigern. -/
  tierFuerErtrag : Bool
  hausZuHaus : Bool
  entgegenVerordnung : Bool
  /-- Stilles (passives) Betteln: ruhiges Sitzen oder Stehen, ohne andere anzusprechen oder zu behindern. -/
  passiv : Bool

/-- Stilles Sitzen oder Stehen ohne eines der Merkmale. -/
def BettelFall.grundfall : BettelFall :=
  { aufdringlich := false, gewerbsmaessig := false, gruppe := false, kind := false, kindAktiv := false, tier := false,
    tierFuerErtrag := false, hausZuHaus := false, entgegenVerordnung := false, passiv := true }

/-- **Satz:** Im Grundfall ist das Betteln still, und kein Merkmal des Verbots trifft zu. -/
theorem grundfall_passiv :
    BettelFall.grundfall.passiv = true ∧ BettelFall.grundfall.gewerbsmaessig = false ∧ BettelFall.grundfall.gruppe = false := by
  decide

/-- Wer einen Baum unter Schutz stellen kann. -/
inductive Schuetzer where
  | gesetz
  | gemeindeVerordnung
  | gemeinderatVerordnung
  | stadtSalzburg
  | gemeindeBescheid
  | behoerdeNaturdenkmal
  deriving DecidableEq, Repr

/-- Was die Bestimmungen beim Fällen zum Ersatz sagen. -/
inductive Ersatzregel where
  /-- Die Bestimmung nennt keinen Ersatz; das Fällen braucht eine Bewilligung. -/
  | nichtGenannt
  /-- Die Verordnung der Gemeinde legt fest, ob und wie viel Ersatz zu pflanzen ist. -/
  | verordnungLegtFest
  /-- Die Verordnung kann Ersatzpflanzung oder, soweit das nicht geht, eine Abgabe vorsehen. -/
  | verordnungKannPflanzungOderAbgabe
  /-- Die Behörde schreibt im Bescheid Ersatzpflanzung oder Zahlung vor. -/
  | bescheidPflanzungOderZahlung
  /-- Das Gesetz rechnet die Zahl der Ersatzbäume selbst (Wien). -/
  | gesetzStaffel
  deriving DecidableEq, Repr

/-- Nennt das Gesetz das Schlafen im Auto (ohne Wohnmobil und Wohnwagen)? -/
inductive AutoRegel where
  /-- Das Verbot oder die Verbotsermächtigung erfasst den Aufenthalt in einem Fahrzeug. -/
  | erfasst
  /-- Das Gesetz nennt nur Zelte, Wohnwagen, Wohnmobile oder ähnliche Unterkünfte. -/
  | nichtGenannt
  /-- Eine Verordnung verbietet es an öffentlichen Orten (Wien). -/
  | verbotenOeffentlich
  deriving DecidableEq, Repr

end AustrianLawLean.Draussen
