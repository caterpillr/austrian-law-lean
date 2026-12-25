import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinsame Begriffe der Übersicht ‚Draußen‘

Die Eingaben der Landesmodule zu Zelten und Campieren, Betteln und Baumschutz: ein Ort, ein Bettelfall, wer einen Baum schützen kann.
Die Begriffe selbst sind keine Rechtsregel; was sie in einem Land heißen, steht im jeweiligen Modul.

## Nicht modelliert

* Die Einzelheiten der Verordnungen der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Eingaben für die Übersicht ‚Draußen‘ | `still_ohne_merkmale`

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

/-- Ein Bettelfall mit seinen Merkmalen. -/
structure BettelFall where
  aufdringlich : Bool
  gewerbsmaessig : Bool
  gruppe : Bool
  kind : Bool
  tier : Bool
  hausZuHaus : Bool
  entgegenVerordnung : Bool

/-- Ruhiges Sitzen oder Stehen ohne eines der Merkmale. -/
def BettelFall.still : BettelFall :=
  { aufdringlich := false, gewerbsmaessig := false, gruppe := false, kind := false, tier := false, hausZuHaus := false,
    entgegenVerordnung := false }

/-- Der stille Fall hat keines der Merkmale. -/
theorem still_ohne_merkmale :
    (BettelFall.still.aufdringlich || BettelFall.still.gewerbsmaessig || BettelFall.still.gruppe || BettelFall.still.kind) = false := rfl

/-- Wer einen Baum unter Schutz stellen kann. -/
inductive Schuetzer where
  | gesetz
  | gemeindeVerordnung
  | gemeinderatVerordnung
  | stadtSalzburg
  | gemeindeBescheid
  | behoerdeNaturdenkmal
  deriving DecidableEq, Repr

end AustrianLawLean.Draussen
